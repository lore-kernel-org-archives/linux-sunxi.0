Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499505;
	b=VJRvTiGPp5oursdlCRZxMYXbUEI3ZrH/LQsgL51trpExPUV9nTaHyTlX5bCuQzfjkDc1
	 5lZBPJwuAa8XoZG5YY/ST/t5sJhOFnaj/evMfM1+WcTrIjGiK8Ig1BJLwLL7i6viK1moh
	 0fxcXD9X5poAAraQ4yYjWg575DN6IhEvfcbJBFvz8Eama1d1nRms/7MUGmCR9tFy+/ijU
	 4Z8k2DtxMFP/Nj/HkyuDWr5uIStNTmsMArjxeX8ayFAYNT8ZFt4VLmdYb8xFK73OcXbsS
	 q7AKAvQTakbRZpcWY39ndOytG+/yV3QVU9poGNWpyhIx5YajXsfdTY+qQKQ6vRoLM+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
	b=rdmM0ehOzN1HGlpQGDXgbfGdSeouedb2hsjodLWEsTtkyprMa0llyT6EplHbji24Hvr3
	 7Zyvo54LHENQC7qLBEvE+EMGyaKqKBq6Ff9nGSaHUmGEENFHJSmiXAe5zcaKajn+R+Lgm
	 kY/i1o34Rrf3cTdJs9+5mxCX1Wiq5bxARBw3rc7SXxDP3o4a2Y/m+T6DsMaJqbb9hCul4
	 fMCh0F/84Kd8LU7Zqfzl+JLpB2YyH6bmrJta1tgP2X3qScW+5vrdfZjejXk+20OO5w1nB
	 0Dajenm+YJ3iFAl1gO+HR9qVLblxfHAadqGwicvxGPC3r4e1+uGJesPfsleL/PGsWaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2FbBjJz;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B371606A31D
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 09:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B371606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2FbBjJz
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so4598545e9.2
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 01:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499503; x=1798104303; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
        b=g2FbBjJzv/yi5VGslBQGzW3ENimtasfSItmqlrKqedN7HFe95sh/6LYroGbESanvng
         yullfOGmOQIrbIoBMvQTTqZBRHDakMgWjkkRmf2CbopVS79crUri5EgcboufCtKP/2HK
         nODsZq4Tu1JPvY5/DWfLxxVThpI6alOO37Urbld7PZtOpl/LSAw0nQj0duVd62LvNd8L
         Sdlxe7TxJZ4m/O0kRnHuoL9MbrQlqzk15gEhxR9UMumIXXqV2c9he24zy9bDXUQF0v3C
         nQRCvSMH7M7sZ2sVu//4eQ+23nfG3ciiCBlOuDFMD0e7IW0X2wOv0to8kkZqyiNBR7ei
         IT3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499503; x=1798104303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
        b=qrS/JAXTgfPSG3v4gnfBHb31LBfMOOCtm05jHGQby5LoWFbSMzMIU6mFWIYUamj6a8
         MPu6tPEGYsFQjFVStx2TVcOrUhf60YjtrCWEPKTQAKA7SyIxnNcKf0hGxUa5iCGc/gjp
         t5sbSIFye2csBIgkWGdmsPvWTPeu6qZKmyiTf9VEmSUwY6LvqcQmPSpRlBZbN8mafEnZ
         YwGkjYqay47rYu+YrFMqwNrChxpvKEkhqR5psfwC63za7SMTySc1r5oRgeKH9a95xWx3
         rul0W20AoiITQlhrY6mtUT1ViIhIjWzCrxxRbp/6GGB0vX1qEEGoYRV+9RzJQJjnTZ/F
         Mh3A==
X-Forwarded-Encrypted: i=1; AL+hErHZi8nl1SrkIYjAABNJKJbOivOq/W+mcBCeCnm2hdrDLiiWvum+MhMADbEsO2IHNqsbvEWxDbjIBkln6A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGdGJhLa8uOCE8amLh4suv31wdvzossI/syjlxnaG4zwlN8fBJm
	rNIAbG+rTO0CR0amn8h5l/YsMSe2PxL8f1mQppQDMflwhvJs37oHJhME
X-Gm-Gg: AZFdTZfLMtMmVMsxDs+Mqk2GoaF1zkoUzS8oKqF0AgekWr6U9XdB3+eX8gZ4YjDSWSq
	hG8+lTUaxRsDIixCbUBFoTi6440ozHE8pkGuMYfpzO1JP+uESCS/eqaobNGmiV9EEaLzxiFmcLr
	r1VzT1YdQ/WqjJBQphPhB0+l+Hzb7SnYL3Qipwoj+lzpBs/nf6vqShLeeUdKZJmViWV9OfUhapR
	6JdW4BwYt5GE3L/i1iOIpf4+jeFd8Y5X2JBCXQYBSjPc1XgieoMopZd1rYA8QTeCDauoNnydM3o
	YS4LzYHMvPFvGIu+y9IwI+7J76vfDbyM1Gljt9aA+3xOahTwnJPggtr4yIcXVedaBKieByLFAWv
	U/OOl+r3Rhx+XaR4iahWrDYHWI9XBxMTFLzjCbR70oYKXFu2GQ7wKnBRU+Kku0n5SPGlDqm1dzT
	8sDFnxG6Ome66SmDl2TK6G0yGACDngt2/issppIUxzwglLgAUWfcfaOHZjP/6OwvNkXXUlYsbyZ
	gNV155hDT0OHymok2e7taVDAza9NiEnQz2sf5vSWOH4W3gasWNHFHLJrmDtqemlvHJyjqueVPHm
	1f9FIeGL/vxIZGMlRVHedtFX5OoKqaPYgloWqKeNMuX1WTHF3qOvnYiU8Qs8iHtlMRYcnuyem9f
	QufQ=
X-Received: by 2002:a05:600c:3f0e:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bd9e0a5c9dmr18608625e9.11.1797499503403;
        Thu, 17 Dec 2026 01:25:03 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93490ebdsm80713335e9.3.2026.12.17.01.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:25:02 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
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
Subject: Re: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 10:25:00 +0100
Message-ID: <20261217092500.2199605-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-3-angelo.compagnucci@gmail.com> <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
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

On Thu, Dec 17, 2026 at 4:51 PM Chen-Yu Tsai <wens@kernel.org> wrote:
> Won't this affect FIFO trigger threshold calculation?

Yes. The port stays a 16550A, so rx_trig_bytes uses the 16550A table,
1, 4, 8 and 14 bytes, which does not match a 64 byte FIFO.

> I think this is one case where we do want the "fifo-size" property
> in the DT.

The T113 UARTs have a FIFO Clock Control register at 0xf0, like the
A523. Bits 31:8 hold the FIFO depth. On a T113-S3, with the bus clock
on, it reads 64 on UART0 and 256 on UART1 to UART5: the same values I
measured with TFL.

James' series [1] reads this register on the A523 and derives the RX
trigger thresholds from the depth. Would adding the D1 compatible to
that path, instead of a fixed CPR value or a fifo-size property, be the
right approach?

[1] https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com/
