Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533930;
	b=CRBkgZOyQ9Te/QCSxk/HgXd70tdgV8EN/UQroRlh6K+LbGvZX/Kzwpl26Kzjx+D0maxe
	 wRNAYq6s4xHwJSZfTdIVXjFLmJ++Za04Mt21yOg2btGRVa67CAKt6AFkaY1uXA/SON+d1
	 iL2J6r/+I7KEBnCISoqtCoEkpkF6dOHayTRcVlrm3XqsnwP6tRlERiQt1H8Yna9ritsM7
	 VbFDnDbh7XbE/mJCn/WwEY0uxixPmU0Mox8hYmKNaPMNmFDaIlw8ZGHZlaOzqOCeKcZ+/
	 uaUcrbaT/motHKGEVrBn+VnFJpw+dWK7rSx2+UHANodDi+LLV7TttU9xHj/DzIaSvLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
	b=j2FwHpVusggTgoMUuTWLgCH+nVaeOYwvH1IIcUGJp7OSbM0exnNlFqZ8hGNqSNty5/4d
	 4CfFIb1ckazOLw8f7Y/7vt9/kiClDL8Tmp/vGSlA1WLPxzGAo4zcXX3SfSAZfZjwKC+Et
	 RFbA+sUtRebwQMl2UzBtLiiSMjZtity5KPzTm50rzpu/rYCRi9EnUBPdcDiL5r8aqnxjM
	 EKHzhobS038sVzz1oFyAdoJ7yJpYJIH/GGXGQF5m+pyNx4An4o0nQjybT9+Mlt5f43abh
	 Bb+4RVQPTtJpzKH0lCJ5omnhcKKLoXoRotPHAl0e64MLpl1GCiyosRWSkbfRgNsRQKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6RIbnBQ;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BFA60A2600
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 18:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11BFA60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6RIbnBQ
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86588998470so681609a34.3
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533929; x=1798138729; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=G6RIbnBQYpDJ6dJkwuhIl5a0wqhtOszBafCEjNbbRk1YT/0iT0FQ54oV0+6Eh3alQJ
         fhRc4qPdIVpc2abZcKLNySZpERSf9t/m97WqGojMm/hfZWyN7KNlqK4k/apzfehgvpwy
         kpxs3MXcVbYJugBTy6PpJg3rH0LXLZvdXmqcGCMJxkIYV5855kLJQpEkATQxTOBldiP1
         75UVTVGsphI8u3DYcfTe/PxVSttALl7Oc2PYAdq8wP/w1qH7xnGl8TnpV5ucgY0acg8o
         Sej7ISjCp392aWtIPSOINJdThsGeCNPQlSz3wfPfdBLNIyEECnTLLs65rJWghzdCqBxW
         BH2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533929; x=1798138729;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=PWUXi/g/R0IHxvoXhRpu8M93BYt8qVrsan2nbr/7CtXpcHvGkbw89nGKP7C/gCrVBT
         dpULnQv1NwQu/LZzzgSNRI+UlgF6PkPoaTmbES3SQmXwj2BrlZOZ9/rK9in+cKk28rww
         nj/syKxT+szHD2Q/hH81lGOHiEDJbhW4/6SOwp8LOtGG1kP5wAusYUIyskxsgoNry8OF
         byYKZe0I2Y02F3GffeKuL3LDtACLQ0EjDARA9ck4jOnscWjpOrAc02daE/P0hsa3cQyK
         lKDFK5vary5Y6KlxuLVAm8GCN382deL0ejf9sreysHaXY4OnxzKyWLnhBUIgMiK0aKZa
         8cLw==
X-Forwarded-Encrypted: i=1; AL+hErE7KurvC26UwaDW6EY9dgmvvRUPoUJy5Ewv5vSIDZ/pcVbooZ6Fhmlz5tFBKW6YazKl4DatnH68i6BstQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG7YpcrjG8nbQCDyTNsgFkTGpsZ6FWQRT7ZffkMJXdy9K2zQq1E
	pzA76fPgyRsDb/R3Sk191c2d10S4qhdKaBQoYCESqYOwm6ZHcZtLGAzl
X-Gm-Gg: AZFdTZcXLUws+JYSUrHGp0puDKLsBtFuLTMgxMdy2QncLP5masnuxRse6dgZC7hDnzj
	0vL9iyDEkYjpudN3Oo5fm32DkXZqgRXx8syA1P1WyWt0ri8govVVS9bijnNUoAQSKiTMWgMOm4V
	L9Fbz2PpcZ6yZKWvuGcowldXBErRtEgAviQf2vtb/ePpkRydsW8rBpmADo0//WmWBSlqLc15i6m
	cTjggkBAUAjEIozZB5S4kFJsjLRzCtROgKyHxaEHSSzimyRJOpfufiTR0R714mnTjSlhydAftc/
	+sFTT5zSGGiB3+AJu9hCFxuLZg6jdLnDLKWFcE7AqYMezYenlG30hBXf9mlB2bv2ry8HoK7kBM3
	mel3eM0IxUV4Zm2o6/kDa+TpOVW57XSe7kN3RjH7L+VuZ1lS16UON/zxyKxWIPbS5dft8F40jgE
	SoYHwoXH141fV5YLxrAwyWLSgWMPGLwYI/cbJ2EqqUBYOALHyZVe2EnEhZciiTtDoUJzR2pJhV0
	BV3KDIx+Q4tQHZ9C9N9TNLtIFMyVncBegPF7TCnYFbvMMqIn+zW7lLzIYxQReina0jlCDmR0eNc
	4OYXx10O/OHL5k6xc2nuCt92lEOEy/GInqtoshZP6aXIKQw0ZxAPMH3q8uTUkSsTfGNqDgsL9pJ
	uqhLn7vt+DD+C8x8FhDN94ydb9Tdp3qTZ+J0k48tkFKXTbaIaivXqTwyXmYQjEXFojfDiTkCpOj
	flHwdCKt0IKhGV7OBqBNclIOB4nrRWAYXlL7hgJE405sVvNm/aNsP+e9dBlYTrvAEOpMkCzBEJh
	ho=
X-Received: by 2002:a05:6830:b14:b0:864:4a00:97ba with SMTP id 46e09a7af769-866303d5d5bmr2193017a34.2.1797533929004;
        Thu, 17 Dec 2026 10:58:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:39 -0700
Subject: [PATCH v15 08/12] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-8-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, 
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

