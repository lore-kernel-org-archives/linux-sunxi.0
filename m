Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237758;
	b=5lVNvmTlYb98q+UQmmIhqFjzZTqdF3JOLMa1KsG3yRkMscwojNSPpF8N+2+25128Dxgq
	 JIevoguTTDqYm4Po4y6LKKBrUAkpjANmLDBn+qLI0UIrbTezY/UUsgJooH7JhoVtF5Eoe
	 KrwkQImrTcJMroXZMotyZQE0N6Z2yVwgxomAphPnIpaEQOhqlWBcCwsCofFlQTVoQ8BjV
	 elHHcjQPO263fXX8m56uK0vOWuXlqKPFqYUlus2w0nWjStCjhVVEJps9bFAqXDNeU8cdQ
	 /ENvjJIcFngntntBqhaHKlmR4UqICuIeFmzlKhUarlWOH9razx8L/pT5Mvd5MNKWaFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=uhJ+zEag7xQwnSdQ+MYfn7imSxEj/mmpGCiORYsN2/ZCXB2XFrAU6zOqbhR5S7JjwGAi
	 xcT0IoAcV+7Q76MysNgSCmK59+TKRGlnpQtHzAuW7BfgEuepz9OKr8Xel8twrF+mVm2D7
	 sj2gB4ArybtJxvMkJA2dlV2ME64UscTaV9aZ+2D1ghLEUJm3pi+22kH2KVlH8M8L1E93t
	 0mRAtanBglZSIvlTNJCzCCusmR3HXKn1cKQBheRVWA+Bmvq/dsvBnAtyx574trmtDRucr
	 E2vmO8nnYQPQHYZRDOTde1i72xkUZsOgPW4JqW8kh+gbA70iFekU/9esbT6GOaVl6/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Evlwe4E5;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA04606A682
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 08:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA04606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Evlwe4E5
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86473d9d91eso657074a34.3
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 00:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237757; x=1797842557; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=Evlwe4E5blUMhwq8pNVA6RQgo7EZLRxQZOpzRTc1FLu0pE9cjw+wsHjmC3CeCqamp6
         68haAPffALGPdPfoyCVMpZWNLbuNtmRt779DmZSTQ7Z2ta41XBzAumgFeOeGp/4P320J
         abFKCK97JEtOq4T3b3bBBTsl4BmYq27k4odjzTBzIUVEyu0v0NelofoM5ykBP28QhE/H
         9nAvsNEgadY0vmnnGDfuV1DUNRFpgPaJ08upMoII8Am7vI972+zdXng3YrU6CKOIemMS
         a+ydgfnMPQuPhWgFOXzd+zOPkRPxy2US8+tQyS76T3BKleYNQw+9sfzcoPDeiY+7bkCh
         cerQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237757; x=1797842557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=EQ4nTJu103+jn+SUkSCM1rHWSicQdrsypBWihEgIsfDszEYS8fvbzjdJbxJuNGnIlj
         Z2P62oZwY+dWB7OG6x5E6Q1v59dhyOtDObGbIRUCtQ0gf/BGRZnm02bf88ZPGePEA1RM
         9i4liwc/Ekm3M5VOAjyvsSOVcw4edU5NFRFydZ+gyUXBh2hvVgKePCppwMtDUevR2Eb0
         67a/b4QGgR+wIFFaZ0ni4yHj1cf49ww0xQl1DKj5uzlnwIeQOU6qogjqqxtAYnnQylKV
         s9UwJ/vMb+56/JQDHhZAGPYhA9CFY8/JrUaGu0p7rZ0A+Yp6E5paKkl5DHpoBALN7AmH
         iGpg==
X-Forwarded-Encrypted: i=1; AL+hErEojOpyA3kc36OzOlMHTSXppK7PYzPkDpj2+OozwCPCJ1s7eZ/OtNsIINn5R+XpS+wiSRC10DVeEke1aQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+kRNv6oYE21gC/pKmhW8lNPVcfT6yOUGQnXZFq4l94X746zQR/
	L8SvLGZ8rVCTtd1qTbpLH4Haah2qHpS9MuKif+mF79s3HqO8gqaobav9
X-Gm-Gg: AZFdTZcB8veFDoFcOOsNmG7dxl0odkNsqh5yZ1aLlKDGwm06IP9VVDf7jqRR9gAzVdD
	1HuzG0jfcaI9NlQPj38ndd6MKJfPPX265VhLWK765jku5+ptwLPVg3HMYBApYfBo8DIlKaG92Zf
	kgnUN/Zmbi4b9v+ygWem2D9HpTnZdVBkPDV3AUaEndeh67jqUZFV1UWjgq1UNEllrDRRaXsd1en
	eiUqqIze15iU4MTcVey+E9lFd5uXmfZnksHlPDprKM7PLs+h/NH6w2knhs0Hv/+Fsuj/QPiKq81
	EciUMCR0x2z7edzS/thi+6jWpoCTs6xQM7K7UL7qglSVV2cPgkHlDNdwPg3sQpeCYKP3xaUfegJ
	dDJapmA/+qEIyiIvXi5o3ZBJqUQkZ9OWuY80vrQJYto7AaUd47gQFaRl+vgwJZhrl6nZJaQboy4
	iiJaCNLuhFaL7+Q3dM7QNE7EV9oSBQdifKaF08ZQnSFN2ln3DNOBBuKXGVSBi0PVB2qE3suYp73
	izwvGBtznjibHYED1Zc6NUIqoyaWSxY61+RAV/WAsG1IQzq5oOocbQ7fA6XzKAQd4MnPEum9ojN
	WEaYuZruBmk+pi2sqaxt+vmuZkfyvU76aniVhz7QxhIJtC3i6Q98iaG3dZRNbnw/uaoDCPkpNSg
	ANo4Kfac/jo3ojW4mjwPiFUNWEBhVXPEJE9t+w44NEKuc8WkkEzEKr+VaB7M8uHRTQ+BKi8Ahjl
	Lw5TmOY+ClF22nDlI34uVAnK5SlQPr4LstY6u0gq99OS0x1Of4nTQKy1HnnYgf0y12SJ8GfRT1P
	PBN
X-Received: by 2002:a4a:e912:0:b0:71b:89ce:bb6b with SMTP id 006d021491bc7-71c623dfab0mr5159290eaf.63.1797237756713;
        Mon, 14 Dec 2026 00:42:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:25 -0700
Subject: [PATCH v13 10/12] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-10-e5ffcdff34d8@gmail.com>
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

