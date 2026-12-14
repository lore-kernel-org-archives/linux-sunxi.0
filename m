Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237755;
	b=l/2z9Yz7GD+GH5aVlChmflb0QNwrwX92X/m/k6lqVnHtctsOMIjHItywssTccgMrKOH0
	 B9TUViltdTC5G/rRoiFnlfQP0kWXynSKX1po92qEc9ZmOYrQt/KHKdAYsF3rIm1qae6dq
	 wuWY/QNvXRgeekwgByYDwqob9n0oMbCJvC8xqeqdrmCCCiXusqmXMNo/s3G7l76PUQVF1
	 u7yIwxogORrdysB3gOoNdeSu04ZEY2O5ceg1nRmD1HeZxpPcRxPmCWuE6hebSEbS+gq9N
	 OIO4X9ioX0fruwAoCVEO5NyZvFhf2dZz1tPT+S+UVDVDXh94yJekJFtSjvH1Oe8AIaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=pBeGskmUKAVWGWgbHmJgaDc18cl4xMpptBITAgfDOBE/DDllPOCk/sJe3kTqWS2nNcPa
	 6EdfVnWpQfCAsZHnRyYGWDZ1DC83qWZl5EKj/Ur9RsrghOuXO9kVw3fHme52FrSTS25jc
	 Zk35uz8Fxe+om1BPS8A9IAyA+fjd9fjadt7QFU8ZuUshdsH6pmHI21TWS6t88zZTlACWG
	 EZi6SGU8YRdcgP5d3BnKwni3MrESl6dq+0aLzhRo6/3xKHzW4rk1Cb1JWRodms83wWCLY
	 xgfe9bQs8PoQeEs5l9vfumr/rLOAXP083nR90QFwYb8xGPoLS34ZNbB9s3A0qL6Skew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E4/v0tqD";
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579C160A260B
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 08:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579C160A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4/v0tqD
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8451a619da7so1962307a34.1
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 00:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237754; x=1797842554; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=E4/v0tqDWLzuPd9pVL/k5ZXNcco4u6QuxEdH06loEYAiYBDn4PwiJtieJVKHAtC+BC
         mFmel25bxXA7Oks9iwVSIm+JYxUNA9OuwoS2y8nMbjgGhueaqpTpG+3T0mMZh7tQ1BoQ
         sv0R1zAwHBmXABNOrWawCEzU38XwKB3/4gO99kSo8QmJ+YgLOriR8QLi6aZxThtPe77U
         vnanbWcFUR2BhhgSSOkWXaloE4EkGtjkTxVBlv52W180vtukI63UsBnfeCvgz2gcBmQv
         MdF+QLxYVBYYuS3zqSj+gp/mCtpP7TRlM220VMtEEFicgPOUEEbSF6N6iYriqYcNdXNp
         sldA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237754; x=1797842554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=2aquLx1297RuAWXpxju9Oi7k5930YI8Nr4smhdj1zOhJ71IY/Ejh3WBNMAcLX8VYMZ
         Azuqyp7shwwEPb0pAZ/0qM8agTfayaV//rHNMBsDQ8wCFQZKAAHTcuAKFUDQMutankeI
         0h4j1rWjcfEdrCRp0cQkpTf3hQYaIk/r9+EooVTNCxX/agTMIwEVH2QrJBUN0YcO4GSz
         xgoBYYT0PVBpUc4tvwdnrOTc5CnVQIpyoVXR+r6Cp3CIbLyhfk4E9mKjDvWUPUHV8J6b
         uEsFLJ6C0AQa/hp5C/lwQLJRG6uYBWbYKoAAqh2ivtQ2Oe7Cx3HNndQTXJM50tLT764a
         iDSg==
X-Forwarded-Encrypted: i=1; AL+hErF+vVijUtxv1XN6DqaN+8ASDLgUDoRFdXgDe+Xk63MhS10jeAWQ0qHax5r3i5B0i+yr/6xFNqRhXylr+w==@lists.linux.dev
X-Gm-Message-State: APuU4Z/vBaAg7qY2nIb8+zLG020BOQ51JdQGdjVBQ8kyi0gUu/zwbWac
	tPg8Vv95U/FS5J5J3ntXDGwthQsDeARNVpPpmxxA07puycpS4Gbb4Oti
X-Gm-Gg: AZFdTZecgtiCxc860LRXGrBUfsX+qWv5tjxl8tf+5bcrHCd5nshB+FVGQRKfkj6KxZn
	ZwoGXAEwP/Bsca6kcFb01MphIQNJWgzMt9N7p9yGmom9WpJklfyD0/RtpNlzIignsl+alS4m91m
	t41Jj4VAOSqy6Wp/LeskBtzXXaJtNDqJ+9GIUVjxgd4UCL7cNu9uPxO7wI2FwUWXeysOZCxZzHC
	saqU29dvd6jAOVwOA2Qmz9RK1AHew/xxEiEUYgWTyU61zDNmI9tKJ6VnGHwhWHg7F5wAFkXJtaC
	8fq67xDQt7CrMQe/kSjiCpk5EdiqPr/R7D5ioZUq7PBg6lFsr76jbnuhye8tH48aIj2x2QtzXPY
	q46dEWmA2DfTCazKzGWBHS704wHZbofJDay0Kz16c4Amf9BbCQFUOgePXh5ZiOYFCcIRwJCBvIy
	7u1i1XhnjyUdwTp9rDPbEPQodf8pppG2CVB+v6uDgk/BqHNmqNDFWguX9W1E7NTKwgpFp/nmSdQ
	tKuYOZm9zP5EkzK9+zq2IJVOYB+9ysFWgu3BcdttRkMMDGhnQ2iczxfj1HWBN9/3RqDLDczYXwt
	NBjou/2hiRNRH/vD7j8orM90O0pI+rUJfi1D2W2Kf/3SViHZRbluPrlDipBRn4yDVkQS5dJ4kHJ
	K3pgEkIoBO1FwQ1cyW+MoOGUXL8EegVH2sOW6w/CLGqRnCMt9DU3PrW9sexNBS4r4DA3MI5DI46
	ewfIzDxg12PB8sXZsv5mPKbpU7G6dipISKtRD/BWTz8nXAj0uoMpLc9J1v5pKgo8I39sOPTLJ/i
	bR1qo12jfPpQY0lxjLn4YKJkA==
X-Received: by 2002:a4a:e90b:0:b0:71b:cd75:ea0b with SMTP id 006d021491bc7-71c621cda7fmr5855503eaf.5.1797237754312;
        Mon, 14 Dec 2026 00:42:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:23 -0700
Subject: [PATCH v13 08/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-8-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..fc1289073241 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

