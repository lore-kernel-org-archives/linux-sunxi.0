Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391761;
	b=XT3LePSNQaogO/Oe6UANTIrgKeptaWMhbM2IDWGr9I+gNoHJgYY0w7+z+4w8a7w5stcG
	 Dk8YhJnN/XbY9XyhLtfxwGAZXrgnUZOWp1r8vrURwokoVmy6G++93/132YfHHfQQL8WO7
	 zargTjdTvPZbUQd47QjYPltEU3CZTSXJbTQeSKAox8Y8PyfPC2a2olF7EvFCimxgSnY6/
	 xYKmQxTGxc/rtiShqCJNu9MJdvFz5qmn/S0tYWt07Y3n5EU1ajbcL5WoDBve9XSars4sP
	 GQBNm6ilmNaKVl90vC/cgRorMFpHu0sh7e7Dlnsq5GGTwyhRrvt+nW8n9fTcCcW1prw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
	b=HkMd/7YnicOoXaW/Q2q2bECb1tHCAnZtzpbwq/99LzhAJGlSVemCef1XuuTOu883PNP0
	 uDyA+/LnfmKqeLOKUoZ5HaI6xzv0b4nGB32gcowa76K7ipxawxkVTBgnWfhhH1CUdttuG
	 h9K0GvvtEYOtsSypW3svGw3EUwdVwWThkXnilnEZREyzgH0PuQO0OrwoXy3Ob1i2DrKO6
	 ++XqJuhf6gw6RK0b+4ld3aGhTiGyhibZ8onOGE7/TLlhrt7AfqHvO62TKujSrrdgUrMRh
	 RzfBZpjB0MkyjKsPLB/AzduGuDHfpiCImVSy+6w9fEtJKuchmqaGFLl/Q8Im8AgVVog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUH5rjG3;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A433360A2625
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A433360A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUH5rjG3
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-865d82bfaecso937398a34.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391760; x=1797996560; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=hUH5rjG3hk8OnQPX6NfsUVaHet0tlklN41iHdn++fpc/uSUZsTGpF8yAZCmsBgDnI3
         7Uafyhw53+91sf35Nhea0uHEKu1oJnSZruuBQyof3HMbtIE4gDDbt8ALZcydA+ZCRf8v
         v1HUZQDpahFDk5ZqaPvORQs8YjNsizeOdWZGsuUMd0X57rmBny9zlX9hgylrsOvLhaZj
         wUgQuxBtpj4vlICG3bGnZQekcAQke/JbiMg+MUER9aaArWJ6AaxbxeSh1Krc0VMUB3eq
         Bubsj3Gn4FsAFLQFb1plsS3EE0rOSUIVt9LWPolE9OAu2nzcVbzDDOM1eBF/KAsBUH44
         RpUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391760; x=1797996560;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=APiup5GQJ4isB/3PjNpghXAvijur+u9ixLBc2nplL4F0NRaN+C3/LlWR51Af70RWXb
         /XRduL1M4X0CPrMNj7apkVR7/w2i/lOCwD56rQKcBaqJliteC/K3MvGmREFEnQK+HMMg
         c7P/IxXiQTbaxQSePZchZNbKU4AixbFJMuG28R2/FfxRpG+edDLNGAd13W9NkdAb0b0F
         mq4fyhMGGPir4hdM301ZSDMWwKk8fYJnmszYqWcB0iANcIms8atUpOOr3Wq8HFUeSYrG
         hquvgM6eOK1Eta8UkMGXmCIfUY7mIBe8mBoizEj5fWNY/ECgf0R1jgv5DM8pCLyfASD3
         +ROw==
X-Forwarded-Encrypted: i=1; AL+hErFbEIDXWqCHDddXRaEkHPeYftxc8Ox2NiNfBYwklDpptj3i97GWdAcs+7oG5Q0fUxjjkQS5c4YHHUGWvw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHT5W8m9sSe25kZmIuKNqk7ebN96SwaR3j0Y3ZbvmOS+NsgDpqj
	+vNlHS0AB3rO+9DB7iHDjxsPVVd9BbRzkSyDmcxhSTQDlNuwCaGOG22t
X-Gm-Gg: AZFdTZdNezSl+87LhC6TQ4LVK0FuNcznQzXagNesLsetP6A4a9BOo2FTnGROycnjia5
	xS/w9nUQdfdC5QIculYtyQoqR6zxTfTJwBRW5ITBTVLFHUvb5NITRZuxAAwOqFCYva78F2r4xvo
	WgyoAx+KzAUa5nGyO69AjK0ZFb0DOAOZ70CyKaNgzWohyur02sncgk7sVrpMpYkERXn7RwPhB3w
	HhTyQWRx+2U9Rw6/sQw/fKLCrCxGlgrQFutIFt5Al4JkvrbhDjoJCqqWFPa0Xj0iGpzvIpLI14f
	BXBhqdcWSL16xEiZhnukIvzl6uajeWrC2iRZ9In3Cj6ydMZ2MS74qmCp1RufZcDDSZT0KjGmwpt
	uLpzGhAYT/Hyr21EVe2C+S3qXQlWxIXoRR02u+u/tK3QNUN5bWtF3XJHeHwexbq2Ca16bqiMBbt
	UIwiauy3yqqIrv/QvTpE5dOcJKB6r2jPVDrnXayjX9U/o/DTuFYA+YYNysRJvolqn6eyTGvIy+T
	nEK4qfyy17MUYi6NSLzIpdZAXoo/vpdgxSlb8HQSBv9VDOFzsgCc8EEg1Vm9Wmh7X09HVZ2/wWQ
	6wRvXczOFfDKJwywbX4AHWtaAlOtK+Z3xQznl2e8MLPGgQMDInWVB6sm7gqmnITXgY+vDB3vqUA
	Sqewd9X4jq91QBvEEhlVRVfhcqcvDNApD2xiMYUsWsH2p1EF3mQ3SDhBVYhdwNxgNj189K9potz
	/U3XO3nX1uMm6H/8j71lcVC8L/UJ2fsHYiy+Q3RaE9cbp5l/gznbJHjvfSOKFZFs1SzeI73vx62
	wE=
X-Received: by 2002:a05:6830:264b:b0:85d:4ed7:1caa with SMTP id 46e09a7af769-8661cf7dc34mr692145a34.29.1797391759656;
        Tue, 15 Dec 2026 19:29:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:08 -0700
Subject: [PATCH v14 11/13] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-11-5236b215cfdb@gmail.com>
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
index 35555f3bd309..7ba89b02fcf5 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart

-- 
2.53.0

