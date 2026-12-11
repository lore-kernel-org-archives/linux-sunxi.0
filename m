Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012850;
	b=oLlzNkktuKtv+vOvi/tYoVeeOAsm6WAPzmATLfhIP45Gz2hTAoIjenykIJZkCRASmtui
	 FkwrdYGTBYqnuc8GxUcB/v8EeYiMmMWPnZlrpgSPkz8N7poRLOlnBx9yX97H+SuRfpip1
	 oYZ2GNtu+lO0rZNMUUtcABDPxfDBAW4NMoepMkPM512xxi+UbM7+fr5dv+0NDtWIuUMeq
	 Lj7AcFZqn2s6D86RsEleKoxpy+NfJFo8SWjuk3IpGNjYd4WOWRKcWTLfaBoS4b8N5B6Xe
	 5NmObKL/KsSWTOWrYhyzoLnvo+Ypwbx7ERMmpSFz+rAiTYaIVrpB6Boa5RohwUDWOtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=MtIPTY2Nu1zdWZK0cyUP3T8yiGKek8hFDaUILoL6cFjstEgAQxMtG5u4cNd+Zz+fTJTF
	 5MgRUXDpQTUbMnDPvHawYhhQ827BWx8VXRhIYY8LMJDTHgbp+ZrA5nQfU/cheoz13O3jF
	 Tyk/cyWXfB+GbGueQITx2J8qTNDN6jq3wCjrTEb156nt1AkrCBnmbRpMXTompyglDiLSj
	 0ucEGd0yFDATJ5CjbA75YP+Zc3pTQz8kd/bPZCSAniMzUM1H8UkWo3IGK/FMRiISSXeL8
	 1H73AeG8CpwKX4KV1wfcGhd5Sdtq+NTfKXhKUdpZqhjTuD1o7UCOvSD5NoeunGkunSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYQPMSsr;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F8960A263C
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 18:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F8960A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYQPMSsr
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ad5f20016so755789eaf.1
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 10:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012848; x=1797617648; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=nYQPMSsrNiNoXgKFCp1DFO5ZA/UIxzarof/PGzRzGtLJ2nqikD1BiP6vPwepIqNOYC
         3hX5Kni3eThEvy96b5Jm5JY1OAvgvt2oA5jM1J+xlPSTLXhcuoQBI/gZC2Xha8gpWFY1
         wG0vKcnhUbcv4dshkl8rAHXmcyPiOy0i8ULSGi39OCF2prZflWW0/xhoqipt4MJ5KCUR
         tu2sUKxUGz7cRqLB2ZPwIcFMWZ5Qs7rY1br5DP2/BMDmaSPy0lNnP1I+RJ/2bTce8Qw/
         U6WUyQ6yFwBc9ZHRSXAWRDe7Cwl19JgadldtIv0ayjhWr9yTy7rZ0+4Oog9CfyWsBH1U
         VtJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012848; x=1797617648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=s3RZUQoe+DQggfbsrrv4EI7bM77l9mvyknaU1nVmyiAx8i4+ww7QZRH0OtdyAFXMex
         FCskRZ2lnSHJw3aVsx8ZVizJCkkbfmsn4YnuS/lg30gjjGkhl40udj7DPMvh4EaBZ3Or
         Ii3tcptgeEIvDiORw66zZ4RmAwni5GFplxB/orloo8wc8pEwLk4kZNfvobJA6ycsiITG
         l0xImYFPbWj40MnMRAtYJBUouXgwwCsPVR3DQz3U4WPXsk1gDt26pca0FTVdjpAgr60F
         StMdvBIcYU8H+LbNWmfSDQDAGURG6jdHjWK/s1BI8pD0dMJTNbx2+uFo0gZ1fz9wS3pb
         kMtQ==
X-Forwarded-Encrypted: i=1; AL+hErFGErxruB/r1YAavWvI+dqzLnizCLlvRTsYL8Ha51ebT25ghuvIGcTHY+lWBkfwYnj0XM7qbYIEv+rEMg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8VJx+JjAg7nO2phaf8fzFDp5u3vqojsfuN8nMi2Rm5iw2m39D4
	lK48ng66mm20P4bBB4ls9Pj1nxT4E9eG9ck5EXnLBlqSPQD1phSqOG2C
X-Gm-Gg: AZFdTZd5+arpWXr5kPr3TzMLi8hgnIl3149EYVUBxv+eArMHGoLSTQbU64zfKWXkcYW
	QGaCRWiExfEgVugvhIBAwdqeWu3KBGu+4Yx9IQULFJ1fBzRVMe4P2c1AQh/qDVIvfYCEJwid8Jo
	gQEcnZHdffVE9RsjxQBawQcmL6TKr5qJL6n6PCyxD5zkw4yx1ua+f9+Sh5ov0E93hfM4241FVCx
	dqiCuNbK1CzeTQeeoeoHPI0RFayHWbmDCckejuQrYLqqIdrzkZugfvPup76xQZe7i1xTh7RHzOG
	X7Iru1tkjQsczg70d7w9kPAj1WgshxEXfPs7uqp/gFFefDYNutq7qWS+lo5wRaYqCKEHul142k8
	2jQqqFgn66tFwQipeImaRHbM4hjjbTwk2H87a4tobSstFNHNvA4AYWUhD/liGjZK3H73NZZBr3w
	0AedFZtwkjfztXDzOrNUex2rpWV2SKjqp/GAJ7ORsMUQAIYF5Ugrui3OxCs6Wumw2/DFAXko8HY
	XZTNIsRjd6WJBtpCK16BLQMULMV+6oD7fUSPblS2Qu8RIypQgkU1Cwrm6PF2CnRK6UudTf0hUd6
	WFyKsPZE341+F/372PPxh8UIqWWXGvLiwax0dY+cqCe8Ol6O2zWkfKiFMyLWeHiBnVF+C0c9Db0
	NaSCP4Ky8shQ+B9GLzi0hSMbPGtB9Da4DO+XTwgbh+PtjWE49cPNlPbP8Ih1pO70S2VPc0+zCiR
	omgOCjGAe0a8O2xCONbmWAW0gSN73ErVwfJ2cxdf7ToaFXneNH8znRJ0h1BIvfyFwIIjP5fTvO2
	fk=
X-Received: by 2002:a05:6820:c7d1:b0:71a:ef28:c18a with SMTP id 006d021491bc7-71c58b81b44mr590726eaf.52.1797012848594;
        Fri, 11 Dec 2026 10:14:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:14:00 -0700
Subject: [PATCH v12 09/11] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-9-baf5da5c300f@gmail.com>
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

