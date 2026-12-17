Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501697;
	b=gzJDA7stwokkRuKNB4zc6qsY7ythcuEm9h060V+7WCirBHXK0PBtFgDAgIr5AsxY/4JF
	 QIbK/3BVM0VxRus6SIgNmzjL/WDljPAZ3BXSSzNdMCPxWij1ltQvZ280+Z0KQgEKH79gb
	 V5wlmM1EXwXO0JESv5tm4o3klwyWApyGkNPv/oOwiU6S2ZKK3Ja5+431kkZXZUe9ON+Rp
	 duDKVIV6PG9c3Aow91+6ACw7ruMJipsk3eI83PX2LTYK5oX1kIMxNacyvIyXzKa/q5KAZ
	 jKQovuXl4oY8is7xJFriqjFgbCk5EnybQuBEApMszG+2vumJD8Auv8UC/BokQpPd8pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
	b=I+9Y6LfVjsGZqu9VwndwSscOLWGHQ+mW/86gAo38G+JhqCam6Cb61b6gAHT49e1nIpzv
	 qdLzHVsaCZXkDfNILlhgaKE5UFQ/eWMTTgqLWiyj935wdyOuYpVv3Vob0fRujz5uf7ird
	 UIeDl1ZxW1fNS0YpDbbfjcKlWE1S3PllVgAMMSvELU/BRHOETAARMqoj5+w5x7uAFtNGw
	 W8G7ku0dSeuOxZdVj6AL4KR7gsFkWBHDK4OjTyIia2yNil45tA5lXm9sN4+kO2ikC+mbK
	 BUn60cuO0lzIgDfRsLHBA0kNVFOjGzsBw3ycCko1FN2Hcstyy8Lf60Sg3hKmdEMNHbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sbu9bFEd;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AAB606A32D
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AAB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sbu9bFEd
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so4828105e9.2
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 02:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501696; x=1798106496; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
        b=Sbu9bFEd1Yuz5/0JvtoQuuu/wcg7pK6TDgm8bBviKuBcwNaasmxZnb7WM1mn0nJIhj
         QSrxu9ZfuOM3kGU/p+6pRrasXyPImzWz3LOaTBopJ0AAC9wK7jRFS4edhruBwp1bPr7g
         VDnnSW3/nlZVbis2TAXGHhcWPPmvKiwQxWgvs0CYwC6m8V1R4eDIwqPZnvI0alGmKMj9
         KIOwRUp3CAVx9VarkDDzNSAQcrjPhITA8UjG2KcmEurbSnou+8vSe07uyipvsBPOtCgs
         1fh3W55tWjWr6LhjPxnB0h7lSba5S+bX8PQ9F4f6vQ3EkMtmP4czwNZtn+B8UZzdaK9q
         SJ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501696; x=1798106496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
        b=x82U7yBJcEjPjdJFX9JlzFXsRe7TQhXLAGQRIEXNsUCPlM2q0Go/e/RMsoa9Vay2/q
         MJEk5ax6OCeChKC4OZwI5K4tMX5bhQl9f+Gmprf9UDpPAFXeowaLGLVsD1l4zu/SboDa
         TzQuaSdABpjqTkMkgrTrItUc0ml/WOUmDyZyy8hvt2kOb9sTEa11EIg/z9uardMcrUH/
         xIRI168TijlOc21eqAxzJEzeSOFrt2WbTvub831+U9Fp5v6+s+c5GaWqcHkilYEPluNv
         YSs8qI/ZFUwCM3IpW63Mpgx4nvgXd3skqwmPRP1NO3PsfvdtGi/5eJquZJTdHm2Pt4y6
         w4xA==
X-Forwarded-Encrypted: i=1; AL+hErGdTmXR9y7kRzQzqqHlusTlnhmqIkErc5jwHvZ8BINq/j169IOEgjxHCPCpiKecsFulpENYgC1MAnu7kg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEAfWSngP7AUz/qspb0XWVUFjNmZr61qAxZpZrqC9432qhvaVZX
	VS8OhbviZstsHq2fiTGdF5aQ1b2Oh6YDlJGE8f57LZxgHKxoPM+rz9G8
X-Gm-Gg: AZFdTZfzfq3an17hApeAYVWfGgO3ff4K3bH381vxqjJcrpJm7o00ruo4O3a7q9bVrY4
	Nd/kSKkyBg00pBC5CqAdvcI9CLlCbjP+2PP371CqnZiSpeVATpIcGVTyNzfAROxGioEic4AnIBn
	RAV0nk/OS6/uUvtzVjHad6G/nqEigM+WjD4n8QCcy++BlDAh9dENGnu8jAJHjMg0lmLUwpxRTuM
	fdt7qw3ZXneDJ9n79Oa92CTOobwO1ZML5uHjv3locjuK+wCb6Eh9g79LX/glBP8lh+H5T+c7/6v
	p9xwFBDdbbKABJZn/2OpQQt5NrKrhCoLqmsXrXG5XDH1lNOIUBhc5Bp+gm14EQMeJBA18dn49K1
	yrk7PPzTMwbC45pbQSAXmxZFWELNmwf7Ai/XJ9MFOMN5FvneX1eEo1UFkgv5NxODfn7//oc5puo
	d1Df6lXj6bIlHXTol7q+F8HiXhia8h1u53sfMfqehiS17LZSMrknLIZ2o2FsRo9MSl5Xd/vJ8b/
	TEEjokPrD9PZ9EiCmoC5RDoKJXtYSqJuBVMfZAT9jTXb3PUKTy/ik+QMZWldn9W/fs+9/n0iGiz
	eSyx5JZo/4R58nHhtp0hlHVaro3YNqgs+eCj0Ax0A/Jdp7qE9mMo6M5tyLo9WpZQGAsmTt2tqQ=
	=
X-Received: by 2002:a05:600c:3515:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd9e0bb2f6mr24164195e9.18.1797501695627;
        Thu, 17 Dec 2026 02:01:35 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:35 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
Date: Thu, 17 Dec 2026 11:01:28 +0100
Message-ID: <20261217100130.2445917-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The UARTs of the Allwinner D1, D1s, T113 and R528 are DesignWare APB
UARTs that do not implement the CPR register. Their FIFO depth differs
between controllers: 64 bytes on UART0, 256 bytes on the others. Each
controller reports its depth in the FIFO Clock Control register, like
on the A523.

Add a compatible for them, with snps,dw-apb-uart as the fallback.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 7ba89b02fcf51..1e41fb8d359ef 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - allwinner,sun50i-h616-uart
               - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart
-- 
2.53.0

