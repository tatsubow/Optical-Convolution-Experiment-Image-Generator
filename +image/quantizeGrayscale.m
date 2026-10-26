function quantizedImage = quantizeGrayscale(grayscaleImage, compressionBits, binaryThreshold)
    % quantizeGrayscale: グレースケール画像を指定したビット深度に量子化する
    
    % uint8(0〜255)で渡された場合は 0.0〜1.0 にスケールする
    if isa(grayscaleImage, 'uint8')
        imgDouble = double(grayscaleImage) / 255.0;
    else
        imgDouble = double(grayscaleImage);
    end
    
    % 画像を 0.0 〜 1.0 に正規化（クランプ処理）
    normalizedImage = min(max(imgDouble, 0.0), 1.0);
    % 1-bit（2値化）の場合
    if compressionBits == 1
        quantizedImage = uint8(normalizedImage > binaryThreshold);
        return;
    end
    
    % 多値（2-bit以上）の場合
    maximumCode = 2^compressionBits - 1;
    quantizedImage = uint8(round(normalizedImage * maximumCode));
end