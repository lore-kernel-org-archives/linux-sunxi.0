Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533932;
	b=i+4RCnzzzhDQhl/0yeoQ5bXwwch0ZSxzyQw9B9frjxgA/9Z9JXY/jlKZj6dbfZo6WOJU
	 8Ed+DMgzQVOVh1eW9O0RZgAB1AGGK750Qd17bcqSLTfHgsMLA00fz/d/0yJbm0fNdF07T
	 ipJx4Vk+nyxy7ksEjnB9gsQgoeVbc4JiFJOCb9a8aJfaw0BfbRzoaQElPnetoiczTDqkv
	 34NUL3cgN7esqF1arfpUxs93naN36nT4gUPISYsnE11AJeU17IsPH0LziIihwGYeRu5NV
	 DVfZgOikIF7YzrDyuO3Ssr9yANPhz75KE23rxdK4apcoWEZpF4OcDxX3xzEKp9NeOXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=;
	b=HEoZjYDVzY2np4yhFH0IPwZMCwX/ll6p+aDYuR4HPhgYnkID7nM0bnSGpdfCoSDITpRn
	 RBChi+xWGb4Q+lmqY5c6d+HsY+OUJzk2oes012sXiKBrPqKUBoBfVuuIwSQJHJre+3baA
	 qnt3Dg0pR1fkg5s7bhb6DoGILh+0uRGMQ7z2nq3TgOpSWKB88Zz4AemD86srBklvPfqtr
	 edCH9I1yWIAA8NPeJ0EPvYFDZYpi71xiLrasut3k1aaym4ds5WAuFohuZcI8p9/diNv3y
	 UarD6IlIZEw/Hn4rI8J/gVqdnOQ3MJsFnaHkioZurkoXGeeD/mrLvgWWykEVtJLoitQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlmtCzkY;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D8B60A380B
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 18:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D8B60A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlmtCzkY
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8629ef8613aso400916a34.3
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533931; x=1798138731; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=;
        b=VlmtCzkYyIy2uKvFN3G7rvbo68b8G4S93a+8FA1ixIDsT7j9i472NhnStOcpApReLe
         Quig54LTi8m8E8mQ471ScsjZPeSUY8ODecunn70UVvMcMFAGKopx1YSVrf4cApkIcoYy
         I8gFX+sJaDHRrLBx6Yl1ZP4U4U189PfsmwCB8xxess3CshBkGrelLLALTpWsktSJm/LO
         EO1whzuLDW+k6NGe2lwflR+OUwTH2IbCpu4oy757NXZ4PrKRKh8CKNUx4Qk9fXYtd4Eq
         dyhAW+rjyiByTWg36p/JU8L4qRpEu+IRlAGNIYVpCO0WVFmX+4zkxMYiiYibsthDPtdf
         PutQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533931; x=1798138731;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=;
        b=SpCD2mszqUgK0/ZtOwx5Ej4uH9xx58ztHh4Fa2+IYDfj+IMC21OeIViEXMx7tv9SBF
         gbQgrgGIt+VSPxgFrPpoQugwngScucMU1ess+ax+ecX8Gt5ET+mfAZA9iIQLiK4T9djk
         HYsilpMU/H8BkXgfgeHEyhvVdsaxLpmEBrOLLxGIrxaxZAkN2KrAjuoV8n68WFdIl+yw
         Knx4J2Hipg0tZOPW/HfSZjX0Plg2q9D14NVecAPpFT3qCsCfMohJl3KhKCV+R5vS2URz
         9kGxOZl2E4L8jTSEUDI8vYUqyXp7+iscFJz8NJl3SihK6u4hiQaElP9cNLJ1cFm0T3GK
         xP+w==
X-Forwarded-Encrypted: i=1; AL+hErEMYvqfmFx+mLn6nM2EOVdVvlN50JPDYtEFQlEUBSLJEqgWr+MvRskoswmRTj+AKHKcKjNgqwOVbgkhIA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFujcSxpNd+XBwYKaJ7S6cE740RYEf5UAcNbNKHjXOAzm9DaTpQ
	9tnQIld3sZK1UwmJAf8YIqx7F8XzsEOxi8QmHGvJoK1hfuD3/BQe4M9X
X-Gm-Gg: AZFdTZeU3xzQW4n3bwgV3SmmKrrw11Pe3QUeBI0vAPuJyVLXwoqQG1GZRGgxcXroUcX
	7BCcP3uXC4WpYeiAewo/pd4QK5/izZX+h4OPLp0eMbTDyzITGtQNkFfMBIXUjPvHmycCDEKVxCE
	6uybfCHD38ACB54v7OL2TNaGvsM6s1db5xfAuf+htYM/4KK93dl8AusVOM4VoszYNoHgTWIzklU
	7sWQ1Idr4dqZwdVd66+dlFuTKMJXpGE+9arECB276zUQ5bRtSuMVj1MZ1BhjkW3BTW0U1wpYyds
	Re2AOCXuz4W/3npnbUXeL6++5hAyVjRyeOuwDPPxqF3luGWtzWARFGYHc5RmOCT0vOKxnkIgn2F
	crJ4LavEVSQ/hd59kXA+omZkmk5NIrCplkdh+GxfjLMyNhYvNoC5D8k80N2tmFsYCmfZJpx2nyF
	aYphXWcrVAlRSa7D7OI1dWA3ftl+NIynv+sAf3bUl0PU6+6Tt3qS7qX9ywhZNKbGKtkjKUHOA64
	Is1QNf+UKmGUG3vFzHGGNwjwCyCQ8mLx1DFoVDCQbDu6O+ZJ9xEX/SsWZoyDQcZVFXOGoaNsokJ
	BkYFdN3pF0jBYT3W7dAnAG5Sf9O5kzbnkR2UbIY7+0576mReA0duo79gNV4zaZXx+G9jJv0dGN0
	lh7Xt15QWYVFjIS5f/ZiZRm5Y0Mjf+nvXgFIa4E10hIgma33wUn1QOOcKVTBZrEWmp4PsEeq6Gj
	yngjMPVu4iqP0U7N7SC8Aa7NX9O8Na05tBtbmIA923UBegGXl1BlbxW9MB/Xqid5xeCIhjN7H6S
	+9eIWwMZP6CU7qCk04dEx6x
X-Received: by 2002:a05:6830:411c:b0:862:c3f1:6353 with SMTP id 46e09a7af769-866303f6e67mr2264941a34.11.1797533931118;
        Thu, 17 Dec 2026 10:58:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:41 -0700
Subject: [PATCH v15 10/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner D1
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-10-61903c94db4a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Allwinner D1 uses the same receive trigger encoding across its six UARTs,
but their FIFO capacities differ: UART0 has 64-byte transmit and receive
FIFOs, while UART1 through UART5 have 256-byte FIFOs.

Each UART reports its FIFO depth in the FIFO Clock Control register,
as on A523. The D1 and T113-S3 register maps omit the A523 RS485
control and address match registers at 0xc0 and 0xc4, so sharing the
FIFO depth field does not imply compatibility with A523.

Add a compatible for the D1 integration, also used by D1s, T113 and
R528, with snps,dw-apb-uart as a fallback.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 7ba89b02fcf5..1e41fb8d359e 100644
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

