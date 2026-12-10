Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894639;
	b=E3fDURLydPtIjSBwzAsYCQhkPyspu4AYCjJ7nACCIaL16Lg7E/DMKV5baZJ73YlyxrUH
	 ex4BsZwTz8H8Hcez6VoCnhrcV+z765ipjpqdptoCNikm7VGB85YrwHYdxj1/GsPlzxja1
	 iP+xaGOS2zGL95C51J0u2eyfBaprgP6yisNNAYjqKYSRPEnNbSFq/pAkgyuca7d2hNl5o
	 r1ofR4kV/ju8tOjdYmr29MsCrW1qut4GDo8JeJbmWhIKulQCErz3NBGL1OVv/lpSKVycp
	 iUSDHCzqFBcNoaBeFD1V6Oa2X8AkjgQfu1adjwdwmCWHVl8RL03RVUcuYrNpRwAYytQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=BvrjizQwGZ6VZHwqO5wfHp7lNYLezAy4SQ9sY9G6IOc31ewVGl0zdJUbMyPA+t9q9B/M
	 LiyJwuUE5h4J3zAr637eZP2WP47DuzDXhvLrt1kCXxr9WEHw9E3DixFwnEJlTProMb5XZ
	 tJm2mZ37Uhauo6V0EaEXVYeQOas+3uuWdZ1iEnaR5xnpTLgOfurnrOGp99sM110aWRCcW
	 Ua7S9plObCiWlKl6WrtKWjlYGwfXY/B+LQLRIMfrjwOFIXEB/pZ8nbuDs2tfG+XNa5BpZ
	 XIoto04FO2JvKwujibDuTsiTNWf4d1Tspa9KSikTxW/KXO0ktwCJUb05AYgDAUh4TjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tj4pcRCo;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5645060A260B
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 09:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5645060A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tj4pcRCo
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86430b4ab3aso250364a34.2
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 01:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894638; x=1797499438; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=Tj4pcRCoWYwdT5bOTbm6TAqPCEtB/6F10ZYO0eJBNn3tRobGgX+jYJyQ8ksk6kwXbL
         kSQq0aStuOd9W/jbaIS2j2WB9aRviMkBOPLXtC66+4byYXEH7S8DexPBcoTuOKge49Kt
         nXbPT1PV++F9YAwgAZilrg+t45fX52luexZ/VHLoVdLueRRP/hzr0n1e0NsnlTtRRRdm
         Wh9OGdtJFwfSWqdZ/5sePnduWoTuCnXvMJC53Qi4B6Q/V7Dfm6CBrl85XqrFrNoDmKIp
         UmVKgQ1wltOtRNLWaq6tYoJNg9gfAOiiiFrB50IskQrKCFXuWHbNJYEaQg5DWZogjXNl
         C/+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894638; x=1797499438;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=eqYw3b+c3TEb35+ic+apeB8/xuuUkOCvWw4coI04OKYYmcapuvj7Z8hCpbr8sjCv5M
         nA0uO2W9rSZjiVcptueGFZzIEmY+bIzhuUVhcmDN4QK2lYD/Wy7Dl9II6HBnXARaeeX9
         lUxfb6FQL7ZvsXo6syLDWhMvKtPxeXL/8Pt9WNqvsdUOVzH1UBJz/pFWo5M9sLCfLMeP
         B9fjE16LQnmNy4WuFUNSoLdcKpM6HGrYSvpoTWDhjzBX4qdp+PClfigogsyg0JJbcxRM
         LhO5XzWOCoy77WCx37JXRCQkwmcVYHjQaxdYGkkCOm2NZP11Fa4fy2QrIowlGwqxgG/p
         aPIQ==
X-Forwarded-Encrypted: i=1; AL+hErH32XEr1nSvXLn65cYo9iuLKi1kj/5O0KZtgu70yoEVWZb7TaB3VZgfSn3aZD8Qn0sCNBKRemW3Yl/q2w==@lists.linux.dev
X-Gm-Message-State: APuU4Z+VGlZdEhU6PCqP2P3DK23W/vkYIkshbX+Te5FnskF5zkfCrCWb
	Pjkv4hfy2MSUKbGPheGRPcWAwPIpJL+BPxqonsN93WRd53terWhD6tEG
X-Gm-Gg: AZFdTZcW0L33hYemRw/Oqu3J27HU6WMAS3c+8AS3bIcDzgYhRa35DEDs1A+qefCbPXu
	6piD6UhtH3U9xHNZuRUK06UX75e6xCm+yQC+/i7sZTqVbAce0ZuOJD4PVQcVTzTQCuWk088nWTU
	p1Ljod+SujgsedDhLR7ZTJaaz81p8EYvMuAl2+21mWV3QgHC0BzuPQ+uRYH7H4TODWssJ4vz0iJ
	ZcCd1IKa3a4VsxsqMnkRxDldVYbqQt9NzUuwREkF4Os6PpWs+TB65VCc1YbVmM2TRlP49SDlIzn
	lpTALiYc6THDEJLFOg3Z74EBptRqUCDHYmBW9CwD4CqVtFMk+RZRnndSBztr1tLXR8DP6ZFGQyw
	HCHfXozIV5JRQhMti+ozHTJ4hkvfPIbrrxR+/GsjGzEF9ujkmV96XsneV8D1xkopQT4te4UyK4/
	QXvx+oL6m1UsQ3EmhAJGYAcP3jhMYNac0n4vPTJqFSQ3EcwXLrEznyy6NEYgt7NgYZeeOW2g81E
	Ztthuq92FJ0EYmjY8E7WYJFK/Q1vnB3hZNn5+qlIMO7xHBjZULwjA/OCjKZdJRNaFEy/a8tIRXX
	zHvcWaRNQEJog7c0+qlrg27f7x7y/rH5yYXA1g2Jmb6U2qTwaXg8SLdAe9Ym3c4pDvHUJeWrFw8
	d2kNk71Qs0nEsM6LkNaatFgUOzZf0b4wd3xyPr3IAMNKmUEESdEiZFYHCywj5azqdiNpDHGIyD0
	IdfrwT4g3Y0zHAXYZYb8JgjE3LzYkucSmTzDmXhb3HhJWiC6zPBfC6vvL45geTqpK0PWFdB3D+p
	0I=
X-Received: by 2002:a05:6830:a1d1:10b0:864:4153:c67a with SMTP id 46e09a7af769-8644153c8c3mr2526638a34.26.1796894638366;
        Thu, 10 Dec 2026 01:23:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:06 -0700
Subject: [PATCH v11 07/11] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-7-fe3dc3b3570c@gmail.com>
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

