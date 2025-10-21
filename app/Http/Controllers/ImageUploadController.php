<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Intervention\Image\ImageManager;
use Intervention\Image\Drivers\Gd\Driver as GdDriver;
use Intervention\Image\Encoders\JpegEncoder;
use Intervention\Image\Encoders\PngEncoder;

class ImageUploadController extends Controller
{
    /**
     * Crop and upload the image to the server.
     *
     * @since    1.0.0
     * @param    \Illuminate\Http\Request   $request    The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse          JSON response containing the uploaded image path and uploading status.
     */
    public function upload(Request $request)
    {
        $request->validate([
            'image' => 'required|image|mimes:jpeg,png,jpg,gif,svg|max:4096',
        ]);

        $image = $request->file('image');
        $extension = strtolower($image->getClientOriginalExtension());
        $image_name = uniqid() . '.' . $extension;

        $manager = new ImageManager(new GdDriver());

        $imageInstance = $manager->read($image->getPathname());

        $width = $imageInstance->width();
        $height = $imageInstance->height();

        if ($width >= $height) {
            $newWidth = 300;
            $newHeight = intval(($height / $width) * 300);
        } else {
            $newHeight = 300;
            $newWidth = intval(($width / $height) * 300);
        }

        $imageInstance->resize($newWidth, $newHeight, function ($constraint) {
            $constraint->aspectRatio();
            $constraint->upsize();
        });

        switch ($extension) {
            case 'png':
                $encoded = $imageInstance->encode(new PngEncoder(75));
                break;
            case 'jpg':
            case 'jpeg':
            default:
                $encoded = $imageInstance->encode(new JpegEncoder(75));
                break;
        }

        Storage::disk('public')->put("images/quiz/{$image_name}", $encoded);

        return response()->json([
            'status' => 'success',
            'message' => 'Image uploaded and resized successfully.',
            'url' => asset("storage/images/quiz/{$image_name}"),
        ]);
    }
}
