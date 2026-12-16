Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391758;
	b=V8cEWE5ttmGbUCR+UuLo5AI5QH2B6jPOtbEgJAYZyf7+pVCRxSh77NqJzf0PXQC6AwsR
	 CcqMDIDBi/fSw96DJ5HMiZOVN79/8eRSrPA/wld8GeUQ6XWrD4yI6T3jS5+HRbtVRunlj
	 bbh9QyB/Zt0VefZ6CPj2rvhRkYpHCLr3nAZt4XWZSfaKyo9jz5AxYDCec4wR+JvKabVZL
	 g54+OKSoIMu0nyOJEHnnVhF8PZUMKtCx+1FrMwLWE7IB5ffMOhMYnaca21utIt+ulGWPm
	 UZy2DFs5w4U+OehVe83bSusDv7OSUobvEKzHK6PnttR2XgYdwlVr4nbzhdhuVgzRjnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
	b=ivcohZ4HdmrhorFPwrdq84Gu0eToSsGdjAgC5EoHwMIWEsKIGFsmPWibMLTzilpPMPJg
	 idsuy5b+8oC5/zYhiVnPytsllUHsDMI6R4yDv1mdU3GOIeUUtuvPOrFuBJRhSjZFanwHA
	 DIbNuQm4pJ88vUQsFvjk2v/9jJa2kgXL7Rn83lZRMxYFEF6EwGDMGGTtz/+7UTCwtW6cY
	 W/+vwgaL95SZ177zvfcxdcwuOTaylG62Cd4dR9kSCMX6IrvGo7H63JBxZFnI0AiKon9Tm
	 YWAONEeFQYG+V3kzBV320omn1jh+bCWy+E6aTAg8vVyhb+u+ofsidinoMG1QUfmS8tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnKmeg+9;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F5F606A331
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77F5F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnKmeg+9
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-70bf1671c21so949565eaf.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391757; x=1797996557; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=tnKmeg+9OM7iZCQwpF4rzO6Tx41+UwofswELF/PCL3p391oPtFDsG6IctFe19WhT9h
         ee+dilmpZBSZOZ18kQW7mk0+OCJ3sw3xADTsUdB25si7p7XAm43U2NDR6gJaF1nTZU+J
         r7JinvLOGea9+KI7otcwEh0cLfxGf4XC+Rkgz+9lCJYLVELVMk3gSNZ7zgi14rZSzpw0
         Mm0iEZJ3zNDi8j9OtNthFKldgLQhaVdr7UMii571VBa3jFn1lPGORXGMCjzQa5pFMUKV
         dfEv5EWDgHQok24HK0GOLEVHQzwp/9GTTJOlnRMSCLrb/w4BJbcNpPSYPSY4biMj3Avd
         GXtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391757; x=1797996557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=TLnFcCHdktammKDoxNfenDoylaXESnG2K54Rd+zYWkIQYKUJSlLF8NGrzb6+8nz2R4
         IZ4uAb4IeOXGUrsd689F2S6brPMuUCXuRq7eoRJJijX4O/Bu6rFdtHxAapXvNKlmVU/7
         eGLjnqvwjanu/ezZlnp5CcrgQ1FmCvF601sZtT7JdWbpanyGhAEonwppo+qAa2KoqsIM
         JQoc5Vggefbg3+Rz+Zpu9dC3OXgoT5wQbItS002SdfD7srebrb9fXBwMOaSybkIRkoda
         7XsomqHtQQQ4i++e9P9KCYPQzPqu/ClLyBDFBSorwyxOsFoue75KqdCPGYzZHLiqkWv4
         0tYw==
X-Forwarded-Encrypted: i=1; AL+hErExzUiJZv4AfnUnPBUShuzfPEAX7tFCVQ8ZFfF91CVUEEWXLAL6bwsKNgQRpJ7PcKbgxztoXb7i/HvlWA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH2oD9+vT180//fAqg6w5i8RRMbK4ppKiwNsAwklK3WLsNfpUcO
	KLwN6zy/Knifxty6M7ZhvHn5ey54GDW6xqtk6c4TdQ3XjTebRL/aLXWf
X-Gm-Gg: AZFdTZc8Ci2iL02GuWJce7FDhcWF8Sw84UHoi2ZTP+Tq+TKtqkUExJJ/KKrLrozbNqA
	eQZWJtQ5EDk9Wh+3uSyDXYOGND218eIn7WoJ3fjSTv5GKm6awcgFIFUCYu+pO649t6nuloYbsjE
	o/CYwCjl7byqQ3KbhEmJGsRs/BvuME0W6fvjqEy4Blkfx6gDJgvEAFyqeRnRgFyvpItzGzjDsjT
	wOfDwYEIBgqzjNRkTgNYXViAbQkkRAwAnAUtm2XF738vYA1PYUhEehCylf8zGisXz3WBy87vZFA
	m/rZSm21ew9ckBYHFMOprsQ4OTiW0ROIt0UjeLcu6+/lKXD+pRkJbWxWNJ3wKU57VdP55UWsP2i
	Z9ePTTbqcx2uzBvIiYKyvTbCRQ3oFN33UUpvNq99q2j/czVuWqdAtmtxOe5mqXgktXL6ehrPS/K
	PpmOUK81RdLRsRsgeky5m8mR+wDVxVPLWP1vqhcJlULgQSBvCkvYkfRH1ogVQgXqPmSUanFYl7V
	l5JhxZLelg29Yd39EMi43CELAomiMbnznfYHkclegmNH87AH6FhUlFjtNWCsjBWDZF8k8ZMmNKD
	bBQeONQVQnEcbB8alzg8+MXqEzD+sDJ+T/PLYDMVzUH8pQ+N76AuOFyl0pIh2VSYnyfkyymsShd
	w6FLSIDtx2y+WoFDhqYrUSaE5mkoEX5juyaqNWhzgA2IoepSJHJK0aZh+bhiLwKVk9jAqllf7AH
	2lfNUQXfTtXURd+DWQVRkX3072+SHFPFEDGGgLu8+cdyNfyBKgq6ZmxkhkYbSarRHVZPxYgEmin
	zU=
X-Received: by 2002:a05:6820:810c:b0:71c:3bb2:2690 with SMTP id 006d021491bc7-71f6ebc2ad0mr1034801eaf.90.1797391757346;
        Tue, 15 Dec 2026 19:29:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:06 -0700
Subject: [PATCH v14 09/13] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-9-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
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
index f380cb0237a9..35555f3bd309 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart

-- 
2.53.0

