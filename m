Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894642;
	b=W2bFCqjb/4thSmwzJm7bsHy2IoKvaYnsuAAWgjuwinTg6PVYxFyEZSdJhmXr275PWDDf
	 GDY234SeZ6FYK9ESD55WSfPBibDJ+rNVWS45HEBuIgt4+eq7is6JkScgeLkqDj78OTcVB
	 aZk+vNcIZ7hbo8hMpxHitEG6FbddawHuJJ9LZTdFsF1sX02RyUCdt2GPlKBbkD5HN1gEg
	 hjxh9lNEJTndBhGVo7wRiFi8zmpGaaTYeDqt05HdW5dumzLaQcMWPhWvsHAuVCXSugjpk
	 QE+anoZlIMnNW/X7YJi6/XmRFbGPO8Tt8fYXwDjgsNhVUono/3VN+sRxQJGwX8IJYIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=Ly2IROS85AhJ5FG7EmxwtnUlEcHZjNTPmHv8+CY0m5aMhtvVUX0/VlIBrsdioaGZ6nvu
	 UHSg2pwIDELJlpBG7TI35mTxV/XC2W7n4Lgqn7lN8ADkHeCq1x5QaZCtLXFpi22fGhvyj
	 ugq7vViEg/ixJLXbYRa8pyq5QmsgriBV5CLAuSHZlOxt2DQoqAGQ+qZ5r4LH/bdnQxxAq
	 AbsztznmFMQ2Ch3W7zTMj9hvz5yqLvNmL4vkUEPecioO7aFPditgAIGfhVxbqcU3042IR
	 d3A/pUAIb5GtQf0mOBnKXFWWBDa9rpjc92UY/LWWjCzDmtcdxZjzMVLMj3ZXhH32xsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vmh6jNbt;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499D960A260C
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 09:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 499D960A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vmh6jNbt
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86156cf8a7eso549572a34.1
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 01:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894641; x=1797499441; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=Vmh6jNbtyjfyhTAz+P8EgDTbJVO3iNIavlCbi7RNYvJa79isWnKJXse+OAmiff7Yqs
         iU65CQQvMQtWSw1lKCMcfH8OpiVBQMfNGI/LBzfV38ErTJYKTXhYS7mVVVY4KALoSRvX
         pLqMmkF9nkKDwLKV8luOP0FE4vN/4o4b5Z+z/MYaHdls6x0CQnQxxow5cQSaizHcdy08
         BW5zdY/S19vOjZw1Kkp9vpUwsHduP6fd0sy7+AEx3PZEkbKWFOhoSZEA5g/mzclv+VGk
         8n+LYSLvHfC0Jy9CsUDyn0FKCHVHQtF1GK2q5yMrdtqj4x6E4MakW4LSEfO4P4ttRjV1
         MKvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894641; x=1797499441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=QFNxoFYy6MqJ5mjHmz8eYiu7cTXOX/Wf5bDKYX17tssIc81SsNND+Q6bGUG5mRXDsG
         M16aRrGB04TNLnBWabnxlS2OpwHs0pnqNInIpMMDWCHbNunfsZYRaAP/gkxF74154vM9
         AiCzI6AS2t70BbivuS/bfkgHrLA53LsJ2arOzmOCdltv0ykev7Z0k354xncjBMLv9BUs
         Qsjt431RND4B0Kr7dIE2IIX9t0gx3vzZ5PLq1whYWRk2nsRz5vIOtn5YzeX2NaQi+wZx
         z53prwtMLnd5T9JIzDhQnL0AVt1c0OY2sbLfIUuEbERgaYDK0dphbnMGjZ9fvKxoQv2L
         50zg==
X-Forwarded-Encrypted: i=1; AL+hErGHY8/5ASyxMmiURYRF/+UDoHNxkP3nb/92ndUQMNOWZxT/KyrtL01/uvG4DXy0Cx7l5bhUbtKnsF29mQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+LSv/CCYmb1x/iRhhODLWOiidYGyc4XqUph+0umsYQkZXarIwl
	Anw/ELczZ0STdxN5k6a+nJ9cdsQjSD5omwYcPdQbdwtL2W/P8pyjLuYB
X-Gm-Gg: AZFdTZdXPEvY+KtN25OdEth6t6lR5GC4I3vxy98qaA7QM2JFA44R0FMj/tKwhtePMs1
	VonGXRo0nYSdmptcnllQyLs6TVhQ46YZJ/cy/INnVyYJWFJYssH4OgQ7B3vXI6P48x3a0ASiKZ3
	7rXb86GupvGT1gB9lMBV35aAd+REjqP1QPKZyCjx7oWA86TkGV03uwwCVNA4NIHYuSsPEAvqVVO
	YkWLeITSrXxn1CL/5zkPYDIOYFdnVnUCKUsWwYH5D+pgKUyRd7czw3mxFSkwEHTvsYsbkJTW2lF
	aQlAP+pZ0+6OuexOeOSk0QmUInZd50VfUK67bDoMPJ7EYhh6vdOL9oRTjvtDoJ4dtNZXMJVx7z9
	qdgXK0t3kUyC+ewPbaw0U5jRx9ouNAJuWRkvkQsQ/51U1nzy6T3pGVPZt7U58zBm4rzHGagAgaB
	1ImgM/VWmOzZngsLXj4TPjrj61+IZ8DdE6iOBHcrhp3qmzXfbZFPrrQ1hMx187oKZm6nruAufuh
	XwkKuKDA9do7Ui+nrAJBr+urkJn+WzuFXJdGzJA18gGbLvZfbuy9qoOjWWXUkD0bc+IwAY5DXeN
	rfflZAbtt1bebhuklsJy61XloSTi1UTp+QGderazeG3DhdEbXl2szApF8t6cvvg7ICau/Rb2SVF
	FDe8lpa6ZhHQL5208+fct+DiporQGlHcIc8IKA6+VkHhVZeuXlCeaJaZFNSkQYKLzSwwKF57jU2
	vY+fcdWlhpi70b5GAtv86I6+mCif+dkWAo0HGFBTRohCOxmEx2O/wrCFni40RZoMUV9pfbATF8e
	LM=
X-Received: by 2002:a05:6830:4c0d:b0:864:4c59:b0b0 with SMTP id 46e09a7af769-8644c59b106mr1434596a34.10.1796894641350;
        Thu, 10 Dec 2026 01:24:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:08 -0700
Subject: [PATCH v11 09/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-9-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The A523 UART integration has different FIFO depths across its controllers
and reports each controller's depth in the FIFO Clock Control register.
The receive thresholds follow the standard DesignWare FIFO-relative
mapping, while the optional-register layout differs from the generic
DesignWare integration.

Add a compatible for this integration, also used by A527 and T527, with
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index fc1289073241..ea6ce99178e3 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -61,6 +61,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

