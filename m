Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499508;
	b=cXN9aiObTBAMXFNQSJjlVTGQZMyVXswYdpCHSd9ZD1AqeQCzamUa1lbSxpJ07Iku9c6j
	 XIYVpmRI3iMRptFOaA9vHMjnMtSq15niYuCsYd7k5C3ixyrYdQUpCCFxQHs2dAH1XvBke
	 24X3QM0eDaXZxwCjA5GerlMpCP0v32vqnlz5PFBxthzvikJxg7DHyfeYrW8sLB9EdII0w
	 d22dCf9XmqrhVzlfIvFMlH7EVGSGlFBLC+iqh5GNlHbRt/44OoSXQ11q+uwaPPlS7qJ4r
	 O1T9AB4LU9fP9+4izxkC56gzzdcQXuxbfdrkWWkNT2UZp28vByVOUBq+ICewjFg1jaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
	b=SBDDpJAdRdpdyrldqtJbaHOAUr9ZeGfZ9dacu/WPnXS3eUf36g8bstHTTUFGEdlPe8rt
	 thcQZ8MKM29Yt1L8OR37esuP0TLD5y5EHWWGvuT7H3Ej7wuQLnt76+nDGtAC4wpCPTcJ1
	 /9/47+kWteKZ2LoZrpXXgyQ+N6/SihgJszG/VyZeeajxLZaz8aF2WlgKJrsdXwcESr3oe
	 qvnFb1U3xmxbBPZNg29k2owdmQXeqH/HQkVzDuG2tSRewsM/VDYmiPasXcHm3aHIuVxXl
	 eKETx7kMgoALP2wUcQw5WpyVUZNGEvdZAtGeGi4yh5HLFf39rJpybV8fyoRZxWb71pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehwQIs39;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AB2606A6A9
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 09:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9AB2606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehwQIs39
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so3246305e9.0
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 01:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499506; x=1798104306; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
        b=ehwQIs39i6OIKSFJ7J3KXWqYoJaojEGd0+yL2wfb9BmHfBYAkqqfW1TIjD9GBGiJ6f
         qXTKdV5HTcnvOUeGMFlmg7UPYUED+Grt5kRhHx2ExbJgkhLKe2ADtYFRYMyi6coHnBNr
         2vQcQPtKMMct7YU2RNRta9E9BK6S5/ffDEwsP7MHyKYGnipeeZ8QWrFl5nQFEXNMb3AS
         aMs/MRZ6xnRFMULRiHPG+dGu6yPhuvkeuxTSo39k1KKaQYvI/a5PONaQ+ADmhqYOLe36
         fswnIrSIyhm7gqgzvgGX8wbygf9NlhG6Jbyq80xJerh4mhM+363zy8o4yjxHU9KTkgRo
         sM1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499506; x=1798104306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
        b=0MvM7LP/xzjzMDu5P3w9LNBdCyA6GRaIOyObPLj5B+1f8bJk6c5J1XW2MEkBhn+gZK
         uFQdcuNyAO4s6Ri0YUuDzJAgCw168qbwPo1joKEqopteEgvGSjANbJ/RiAJ39zc58Xxp
         G4ncbFJf70xgRhuWbp9ggp5vuBTQlLQo+4bve4u8326mZyzIm34Q1FJsDtRN2xqlQkuQ
         xI8+Foa4thUeNg5RgRvvB7L94/2Hk0bb3wCz9RIrEOcHuet92Ik8RZVtM3fmOj2k9Tzi
         S+JqdjBJgA5x29abmx67nMLmjPOPE3fI67hj9ICz0sSbjh009NFNwBkPD11ncHcAHA3B
         xUZQ==
X-Forwarded-Encrypted: i=1; AL+hErEQYY/AardUawmiWdylKFE8cJMk/Bw7v/EPIKfjBRgxupVrn3rIN6dv0COLUsiIdKMtRZMLUbY1MJgYWg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHcn22XvlBpx6gpY3t3j+hCmljv9mOdIAobVBobt7g8hgAeVKt0
	YcQMGboFm1j5Z12LBLSep6LYMgWzrWjgODQsA3eqXfTq8+N6psuXyqk+
X-Gm-Gg: AZFdTZet97NloDTcjY7enwDyxMx/aSU+1NaHhz0k5MEftWqx26PxZEl3jDqcnOY7qcI
	ONQ7s2huO4kJ7S81KcBqLzeCuSrYyOzLvp0zQTtlxWfMPqb3PB2F/xV6Q/bNpyoYyublbgG8zQe
	XT0nqQeBc8Cf1ahXtQ1IH7Yg4HAR1kB0S4zGf3D642zmLrxWzo2fHC48pOIUmZy0nktTZB38Zpq
	zV7Gt6rjhylW2ddhKR5Gci3l9oSo/VabLl8VlKOzRgCBSV1NMhawGCpQinNksQntpTmHTv/Uvqo
	k9hD7D5MlkX8eSg9/jOuBxrbgD7u7GfIS00QhTCVgwkbHVMsdazZnSFAktRmh3W/NfK+W7USOir
	0iRDthJCqUJRs+9lG8N1K78jNHx3mNwOYfOE44orORHMSDjFDU34lE7w7u9bDRXOK/Ub6U7KiGq
	u99LrbN6DxhH60YaIlXxjpk81GKgJRw+FR1DOO4aoVdtqne2/fRyYd/j6hPkcMzg7OJX0sFNt2V
	WCr3UX645A4B8RcLXv6Zw1DGXD2PrPknAXq7Js7U9szp//smlU+WpaKhoXyjRrMX7GpXPZ3vCCG
	B+W5ah2fngr6ctR3LwdpdbFbknODD+3OSysEpapDIHtomTukAtvBX7ZPqd3eaGZ7L9i6HR77
X-Received: by 2002:a05:600c:6749:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bd9df4e1dcmr21719595e9.2.1797499506041;
        Thu, 17 Dec 2026 01:25:06 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm100320425e9.3.2026.12.17.01.25.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:25:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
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
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 10:25:03 +0100
Message-ID: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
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

On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
<james.hilliard1@gmail.com> wrote:
> This seems like it might overlap with what this series of mine does?:
> https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-5236b215cfdb@gmail.com/T/

Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
H616 patch, but without the RX trigger work.

The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
A523 setup as it is, with only a new compatible.

Would you like to add the D1 to your series, or should I send it on top
of your series?
