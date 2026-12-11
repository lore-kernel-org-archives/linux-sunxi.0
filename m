Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012848;
	b=xmxfOx2ZdmOKY4Nb+FuVdGQT2lHwdBMXWaxCJsWU7SG/ItQF2GpF2u0gbZG0nuHEc+m+
	 jXO4yuNIfVY7JdhrvGJGFcCbUqqzRFlshDQ1PvqfRS5JTKQX20nQFjESnQhHwyPf8v8q8
	 h5bMjh4MtsjQBiQieskzgmom31cYxt+DvtEzkebJgaobB7VCZbSGNxDSnnhDmqWK8KkX9
	 lOR8MJfCOzK99bnKS0/pdR/zXDpHxl/9RqGuukC9OStRjp7P41+j1JtDWLhB8NLGutFG0
	 /So7YhLtKS9MTUzIpq5YNnHgpzFlFQrIBSib4w4iNxYSOobtk62ewlVqqxVnNMG9UxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=W+zq2WpOqeM0R01eQMCycDfh7T7JIjr91ogOwW4jWj7qf/A45ztRqWh2ROgPg1mcv5hu
	 vRRfX0R+49HXUGUF1RFDq7F+7lsN0qJyEa5o6DprAMlXByVmFAmj6cQTYriOwqeCxxtRV
	 cz3uk86MJHtY+41wG6XFUXKW9QX/0jprwIglfetbcZzidTdpQsALuUpyFxaDcUTQ8PlJZ
	 3HZp0QM9up5kgZwd6jigHNmdtSWOOP9UVX9ogaDEivG0A/EJeP9zMHY8vIwbDTUQjiAEP
	 tY0G8bnWFyUDp53yS6pPr1tZHo/LyBy0yDdtDmnkFrAMJ6MOpe3L3KVDzr3MP45/L5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yxV3SpIB;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5185606A334
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 18:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5185606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yxV3SpIB
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-864199c81d2so718846a34.0
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 10:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012847; x=1797617647; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=yxV3SpIBS69tXqXQqflyaNROSSSVRbvNzcSTosaJgJ8U4jKYutvWWruqfjzoGyXBiM
         vn7R1J6wQaxBGjf3OwA7uOUycy7hKdTORKMQE6dAWJf7qng0Arp5B2SgGBXlEYk+BHPn
         qJKNPP1QbO2G8D6d0FurxePa1WBESe87GEwQ+Othy1COhzbLgupP8+UBaE18/Esrrnmd
         QVvrmCBn1UPA64RUrjCUhhPnyIE2316mqutXp0Cc3jCcw1Sib6tObF59Ipo4bmBaTLee
         hBTzllDI3BrA4fQrOqMLUCS06f+UgOoxaSp4XOO92qVDfoeAuFDq9NbEVtnIBQyhjzIx
         MrmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012847; x=1797617647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=AkK50sWngZrg3V+dbh7vi/fWI3J2Vox8+p4ZEuooJBV7fdyoT3l6XrlD5ty8jcZtun
         D0ZXf31kAANka2rGTfytjtgQtVBM8F6P8GwWe75/R8F0VV16T38IN4r1ldjAT/OT+zJP
         QBLpCIxE6avtsGrbG91qt838R2S8KgFaoMDYf04a72NqOyAP8fj+5O2aH4z/LUSuDok2
         KWoOrrfsS845CgCA90ybX76jcC6krCcQooY0ae9RURqmpfN6S/0Yy1FIvP5Hxz0/1I2r
         i4I8zxK6yj2TEDnUzROfcLLCn6UxnAEYxub90ptWyNFJ70tHG+j6Kfixdx7yH2VMN7Ua
         rpRQ==
X-Forwarded-Encrypted: i=1; AL+hErEmi36GZvybkX2tB8iMEFbZyuNynY1La2WvAIqh0aXB8rN1I/Tpnu3++5yJM5X96ewaBskZTcsXpVFLPQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/Wu1FIur69/PnEj4eQreszOZaCz8Us6xzBEgTjfv95koZ7Qgg/
	Qdh5kgDdbqe1tZaOZrPIgZAGtiHwQks+qOd0FZu8ZCu0u7EbSyRi5PC9
X-Gm-Gg: AZFdTZe+de2nu8QK6GPcrNLA+ZU5qvkAl2rI8h3y6VPAo+dPZQ9cUUK/5skWn51ytys
	GuNcfcR+4Tmrp9TDcguKdyDMMHhVTKLW+H7CtuZKdBcAZgxtbpY1xIOqKZ7SAvGMquPQ9fbezbI
	1nrsOjlfRUdksRBrZ6xfQ/KvG/3ei5JYKvmpCaK/a2qFXfVpIrjEPMQr3xMt7BFxkaOGzRiFed9
	UTYALK9DU23iwMOBdVyuT308wloMU7CUpL3YvB9TqOAe2VCADYHvzSILeKTruT/APX3gwxUlCvv
	T69RXGhnJ2dY0T2M+6//7lJnLFDMV04QbSE5BfLifG3kGk30lpuDJPVcguKpDG6lrhiQ1enogOx
	NwPTJ3p86ndmRODgaU5eTEVJhQzAfBNFSjDaEBK7dmhL4c7D4VuF5rZbxcgsJJ64A7OaFxDAbha
	knAiArP6mGBjfUt6/RV5cMT/KTq3VQ6pp7laDwBhkbWiNqbiX7tHqnMzZpOTPV8aOirg680xSKo
	75cx9wtW5AestiPtE4aAygXR2WQcgK9O59k/mbfXgPTpI9Rj8SCSLUOr6pHzMh4CkfhCUROpu4X
	5TvN58z3IkbCUwHUZsE3pFsZBf7iJ1cKwO6CsMTFgOnTH9Qfvj8x7Awobz5ZIugTSj8NycflazB
	byZgvmofc8t2sJgJp2oWMUAUT/JgVz9oEa0Wmy5IYn+09Yozs8+6U7b95n5gkcIysMmKNSFUb3E
	Y+6EnGWtoGBLA/Z/XONtzTIbDsSKysJcEx1Qotw6dnj/fPAQa/DVlnfQJNvlSbVuzXLVtlTmS0E
	38=
X-Received: by 2002:a05:6830:3813:b0:863:6af3:7c32 with SMTP id 46e09a7af769-8645bfa8667mr3877034a34.29.1797012846779;
        Fri, 11 Dec 2026 10:14:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:58 -0700
Subject: [PATCH v12 07/11] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-7-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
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

