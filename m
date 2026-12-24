Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124616;
	b=HMuLSHrJJaP+heUIgmd3lWkPZe1KYEWl21O5EJV/zQqjHt4uHC9l313HMfyqLTZcMhYm
	 l14jsABpEw3/OK7zfv3f3yEYkyruetecUJik/49y8CALE+AI8xs4gNYqjYMs+ojjkAB7B
	 yAsr3gJAc23ZWKchjkUeFMOXVx9RdQWbmbBsrptiN/a7eK+vdensQddLD6BeSr3x6LFNs
	 +f1ftM2Rds0dTyK7E1vdAjwsiyLqbp68xVaCtvRs6rwJ8JmrzMpLNXrr/4M0+xAySuRlJ
	 JW8OA3oqQRVGCldw62kx4EaLXPq5Go2bmA2/okztPqM/hDme+t9w5dyEUjZugapCQgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=s5E40Z684LcT36Hv1qIctfBRr/wWcSvLvNKue215J5Q=;
	b=x2fTCjWQPYC4sN97XVqggfqsut7onbUNY2dB+HjyeAzt5uIhhus9D05HlhlmDIUbUy9L
	 fp+WJYoYrI46sc9XtbTnGi4I0Q4ByLvlRSkB7b46QY9VxAQ1z5qwJjDIhxF5p2Bg2mat3
	 gX6abXZaYZBj04X+d6dhkyf09Rsd1vdGF1IIVs7/SHme53Oqmgge2ul6SFsC9ucqfPfFZ
	 KjNPfYqYJ+hbc1P/70CRTs7VVIjzq1u/Z+JaQlFcGy4lxPZpSF0JPkgKF0dcy9RrsOhG3
	 GBQlePOllKEZn3TO3MhOyyRrvSceW6mJqTgxQN9vgoeMTjzcLVVpanP59mPY9689xvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBGcglg4;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1FB606A320
	for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 15:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F1FB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBGcglg4
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so1007393c88.1
        for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 07:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124615; x=1798729415; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5E40Z684LcT36Hv1qIctfBRr/wWcSvLvNKue215J5Q=;
        b=CBGcglg4VnVZWadux9nofvgqjOvJaU7PfRwSKbXC7QZy9O8paKvuvug1qUrLIAHD+y
         92nxUs/qqFlA6GEbYdXOJWOharvjYtndksKpS2TIpGv70AGOxDz6/0m3y49Gg3DQ9S3C
         9M8v0W+0Bw5xd85hD66WM1Q0Is/fWKlYsdfmm66AK0TeJlZ6PgihezZgLH55Nan2hc2j
         Rej1XdJMuYgayJsJ4I5cfapl6K9ZeJ/dmg7FCJUftf3SuMkdi7IJMMg10muQNmSDWwBz
         bh8/Qq+cKsXvQi2K7MjazhC7+RF3/OEInP6ibu0b4ioBZgHb5WiPSaVWB3Is4RwLru76
         F92Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124615; x=1798729415;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5E40Z684LcT36Hv1qIctfBRr/wWcSvLvNKue215J5Q=;
        b=ZoVDpVJphPNCBQxSvrVWwj59z2IFgqGWr/llFtWZDQmLe4owFmrLSKs194X7TVAhhA
         /nQ1DD6+jM3NPDzIGgHfdZtib/x5Uzsv7t9TWM4vhaK5TJTSMzRdeWSgyL1jADTOPsSJ
         uO5tRLlfcG3UhekA+s7aGsTjksV/3jqHIgKOTmrSNZmX9t0jYTs/EaoI9FD+INDklHA7
         rW+g5rly4Dyqa3HMg5La12XgObbI1Hbsh8xQH8oYmlAoTGn+l+7N5t43crsm9n+vos9T
         /4zqzfCDRxu5f3v9OKZRXcKztSacKnZbx+kI5zRY9tAnfHjBXksQiP2nwpbgg40pX7t7
         ghJw==
X-Forwarded-Encrypted: i=1; AL+hErFFplHxPVEq9sd87NoZc0MUrnYohxXQz71QRkhokn3POmiGbggdf6QQRdpkp5ikytzIxxMYFGtPKudajA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHIa8ylfRD7Zf9CjYo4N+dj7hcT7pej4lX2vEaLglAEpC0fplk+
	x0pastU3vwZvt1KyD2MlRmhVdXCgEa1BZz2TkX3RRHpfwZ0sz1R2U7wG
X-Gm-Gg: AZFdTZda+CW1aY8IKPnMpfVIYDQCrvT+nxuqFcgAhuZc8Rsrd79TKP3Jx+HiZcqIPX8
	9k+cct4+G7+eR6aRzQLj5fsRkEq/1MrBaYtUsZOvwoewlPH38iVf6VERrZNJ7E7p8tukqh56A9F
	hpc573M7lwPmqNsjdEtSLCV3ubxI5Fitvp2t22GRv1pl7+bD4C/8o9c6jFcNanb5qtB/tq9QjD8
	TsoJ2XQPKJhWq/ohY+kpTdY+9tJsxzo9J9EsEHpfsWkg6KoBUk5qkkNrqF2yri4sL8HoJay6XXe
	abvRoJyhe5CqAupHwg4ZI6icW0RduoCSJtmYjWXrGer6tEo+TeIm/sG+z2wI84uFIV1Ep+8AZmv
	2YKJXCnMSLp9hx7Ar/OKdkBTuI2KAKK+eLFPjUh5MUJLqOV3RDAfYASc22+IXR5oThfAIohPVwO
	wiMgDrjqaodYrcEc2lW87/8xIsniIA5/CTtYvDKl2A7AWQ9QldRNNQMidbdMmy7NjDzBfUa7Vb9
	jmRMqUAdFz1Ufn/dBTxnKLD0chXXoGAgc4jJcb7hjET4JQ6m5gdODz3lPV5OhETfXTY4wE32W7R
	ZY67heWVi1EvikJ+GC2rUg+yPp5lTjr3j46F7sDACwChZG93xsQnSfnz4rvtSrmG00NhBaXZnU8
	OalvazJiKXalCXWN8SSUcOA5uaF7x9HKKxilChEtXMLNszuUkaDAaUwQD5DXIYuIxUfxV7ZRlE7
	U=
X-Received: by 2002:a05:7300:8196:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38b278cf02cmr12987116eec.20.1798124615460;
        Thu, 24 Dec 2026 07:03:35 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm3430251eec.22.2026.12.24.07.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:03:34 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Thu, 24 Dec 2026 12:03:29 -0300
Message-ID: <20261224150329.30461-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261221131357.2904549-1-wens@kernel.org>
References: <20261221131357.2904549-1-wens@kernel.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 21 Dec 2026 21:13:56 +0800, Chen-Yu Tsai wrote:
> Write 0xaaaaaaaa (0b10 per bank) instead of 0x55555555 for
> BIAS_VOLTAGE_PIO_POW_AUTO. Hardware-tested on Radxa Cubie A7A (A733).

Thank you for this fix. It also cures the SPI-NOR on the 1.8 V bank PC
of my Radxa Cubie A7A (V1.10).

I compared two kernels that differ only by this patch, alternating them
over warm boots. Both are v7.4 + sunxi/for-next (c9700803) + Jerome's
A733 DMA/SPI v1 and other A733 series, with the same config and DTB.
Each boot reads the whole 8 MiB flash 6 times.

- spi-max-frequency lowered to 24 MHz, 10 boots each: without the patch
  the flash is never detected ("unrecognized JEDEC id bytes: ff f0 1f 80
  00 00"); with it, it is detected every time and all 60 reads are
  identical.
- 40 MHz, as in the SPI series, 2 boots each: without the patch 11 of 12
  reads are corrupted; with it all 12 are identical. This one is
  intermittent: I have also had clean boots at 40 MHz without the patch.

With the patch, the 3.3 V banks still work: SD card reads have no
errors, and Gigabit Ethernet runs at 938-939 Mbit/s in both directions.

Not tested: eMMC (none fitted), writes to the flash, and I did not read
the register back.

Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7A, SPI-NOR
