Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121560;
	b=EnAJlSmtfVPthpOoRT1uWPigV+21BIZ8sOlwuqX73yJajz+9WQaQWDrgbVIz7VB3GJOZ
	 BNXsCZ9LYWpzdnaj3+wSIBkB8AcqCZmPJfrIVhk3I8NWvbnxoBXO95rvS0p2FXaKowJ1E
	 XZ8DuDrf5jdtWcX538Y0mub20E9Iogo8UuCuJwPMFwjZe9DXjB/trx5eiX4v86J0RV9zg
	 VpkNcSH91uUezM2LaZ/6PSmY+Lnf1mFwDhvpGS24AjF9AS+ci0wDJY1FrDqka/1lCGAUm
	 1Vn+JktvOW7nMn2DHj1cpe5tLgMyTTZKlx8L0fqQfaTToCluMJcIiNBCjQb7z9bmahg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+fRLOtQ3wLXM1V7tk87ukC3IT60C7xfeRSOGJSivk7E=;
	b=fnLSOdYhKqxFwocQgycb7xk6/yfuxVq5y8F0p9zvLhwnlfzxuIE4t2Hh22el7R2hMw8W
	 fA+nLOhJL70L7XnfanV+xnkT2PltzmTpOeNNnPfDu72C8W/nMeYei5hpDmYuFAr8FRKZT
	 2Vn/Td0Meu5gUbap/CqEELHxQ3Q46Aca9RjM8wFJwyELes9gr3WPQvBxUIE088tC0xt/h
	 plKP0pL8AnX1ubO025IuuB7dyHeH36I+FaFlvEdsN9z8WojRYJhQADtNH1jrKEi72Tgj1
	 fKK9DQ3kcTB963+5yZ8HovviH6gF4PAwca0cKLv6+WqLvkyT5fwlF+iRHalm7ESrNNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QnAlrvl5;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3247D606A31A
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 10:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3247D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QnAlrvl5
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2db1b9bf2so3874805137.2
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 02:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796121559; x=1796726359; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fRLOtQ3wLXM1V7tk87ukC3IT60C7xfeRSOGJSivk7E=;
        b=QnAlrvl5aG7r0yJrJj78N+q2HC4CD+awxJx4mFubbW26rSMgh8OeqS+B2o2pnKVF7b
         djs3XYClbM9lirt2R0B75TbR+acCYNE+XyRd4Lv7kjfDw9egH8A8Qv1A9GMfnbW4kIeN
         /NSrCtqqWyBUJ0tWkKmk6PK5jUYKwImCk9NNVB4n/nspYa8oMpB8FIQcmG7ieh1vdevz
         oyPuMQl704f1TfefcBAMJNPg6EClfaGnmJOy01u8xa0i44SE4FH9cEpzDeOde2RNNl+b
         9Pu2bDMZ5LVwZkgRiX707JqUW/D6yn2/G0gvkNU9+erwo7DgIfnHqMtof7QW37mZwMqS
         50Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121559; x=1796726359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+fRLOtQ3wLXM1V7tk87ukC3IT60C7xfeRSOGJSivk7E=;
        b=QPuYxruotAfky99E7bTImbRO4cse089/cbiTKZz3POd7Gfm/tKNHleS9hJAfY0WPy2
         Zxp4UwRgMm4rI+dY9D/6jI28TKin9oIzgiDOlpgB4ezragvzCifpFa/WYc/9+VEuv9hg
         BqVJec4mYqWrD0d7NpuMN/VYGCy7bUv3uxxORLYzcmjKqy4UCHj2oI+PJOWDqT3YoQC/
         lRC39WFaRsZWgFRcCHqmk/HV5n++F1y2gxPadqxezEX6s7HQkJeT4bjbQkyjueiR167I
         i+2DIxM6RVGFFff3Eb+S6Np8jJfGg8HymeYQk29owLPqrAs14HVBKjyNyCaSQDYbkYCj
         mv9Q==
X-Forwarded-Encrypted: i=1; AL+hErHsZK9zxP9eJ+HL1fQTqntEFVFwyj07/V06bg1zQT1v25XtgqzgYDUe147DEEw0CuKqea2FJ97L58purA==@lists.linux.dev
X-Gm-Message-State: APuU4Z94U7DDb3M2c+L+fPAQSqJfGJ39Pm98U5kROvXZJd3zROIGmPqL
	Z6xAjVQZlofZozIuLrQzXcIo/ZuaUwlZ0Tmnj+VS7YqReRVWxrhMApQ5
X-Gm-Gg: AZFdTZe6nI45q2aXWIhxZc0Ndff1z7aSYP+YdsPQMl5r8qpxYdbsjXMcCz7pFqkXjwj
	PLbwNGWTTCuqcdG6tdj3mCeUwiFe6iQS/2FsqP4i0YIrB9vpbGdIU10kUuY7WD7+p1zrVp1X6GX
	VY/zeLqcICciKAL4DyIenGhY13ADugz8fJcmMoipyAniuWLUllG1CLdVMjVniVtR38uEEt1uW3b
	SuUbjl3siwHBsMNyPIDBW5F6hZpiKEn50DXoKsZoGNGBUR/Kl5Og5pBNk5Bd9Pcq9WBsV/pXIMA
	NJglXG0tvNn2bflIjC67BGA4gEbeNv+4+bqlxuwRs6JbKOauwdAdI3k1dmuUHv/OQX/hIGH4DQ5
	3jum0v1NxcKhbblcN94WXp1petiJMhh/gvTIS3sf+X+W6RcWdDJSpjtHzMrV7dqZ5HBjmynxBHf
	J+aia60r9whr1Vun9pUnUZqWzLRrixEdl8pv38fYJOpBbe7/Bu3T45NN2G7xUCgMv1ATgmm7go+
	yXj3SpuISeSzFX9bYGwQj5/WaXvYOOyyDBXiL+E7F2ublfjdoyBsCyMNJ7AXmjqt42oYCPXYlqo
	mAvT1dUb3rb3P0HkzHlaM+raW5MlugQC626+3KC7JJT66XiUgfgrGLhEfDIL80QdD75OE3FvR/r
	BdqgSfFcmfcRrjJA7Z07KjC9AOroGgJoBnZcd6MK+8EJer5QTKcdhv67GZMFSLfC1SJx34A==
X-Received: by 2002:a05:6102:3f13:b0:7c8:18a2:f769 with SMTP id ada2fe7eead31-7d71e3723aamr22652171137.0.1796121559152;
        Tue, 01 Dec 2026 02:39:19 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:e1d2:86ee:e41b:f19e])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6df8a28dsm37815863241.4.2026.12.01.02.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:39:18 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: linux-serial@vger.kernel.org,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Conor Dooley <conor.dooley@microchip.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	ilpo.jarvinen@linux.intel.com,
	Enzo Adriano <enzo.adriano.code@gmail.com>
Subject: Re: [PATCH v2 3/4] dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733
Date: Tue,  1 Dec 2026 07:38:54 -0300
Message-ID: <20261201103854.14229-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e4b340e0-b5ff-4612-9677-eac1e24a494e@arm.com>
References: <cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com> <09f3a181436e6f19317224e583c2fdaa787797d7.1792439398.git.vinicius.eduardo.pedrosa@gmail.com> <414bbb7a-1018-41ac-a580-cd41708c6a78@arm.com> <20261021175822.318717-1-vinicius.eduardo.pedrosa@gmail.com> <e4b340e0-b5ff-4612-9677-eac1e24a494e@arm.com>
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

Hi Andre,

On Mon, 30 Nov 2026, Andre Przywara wrote:

> Thanks for that, looks simple enough. Now I'd just be interested what's
> your use case here? Are you driving something through the serial port
> that needs some runtime adjustment? Because normally I'd expect the
> serial setup to be done first, while no transfers occur, and then never
> change later again?

My use case is the serial login console on the Cubie A7Z during mainline
bring-up. I wasn't trying to support an application that keeps changing
the serial settings.

I found the problem on a normal boot. The console stopped handling
interrupts after the first userspace termios change, before I got a
login prompt. That was the false DLF detection: 0xc0 is UART_485_CTL on
the A733 and its readback was taken as a DLF. It replaced the BUSY-safe
divisor hook, and the IER restore ended up writing DLH.

The clock gating is a separate issue. The A733 DT provides only the UART
bus clock, and set_termios gates it around clk_set_rate, which can cut a
character if TX is still active. With the CLOCAL test, five runs were
corrupted without SKIP_SET_RATE and five were clean with it. The test
forces termios changes during TX on purpose, and I haven't measured the
corruption on a normal boot.

> Just want to assess the urgency of those fixes.

Only the stall hit me in normal use, and it broke the login console.
The corruption I only have under stress.

I agree the A733 binding shouldn't wait for the driver fixes. I'll
retest the remaining patches on the current tty-next, with James's
divisor fix applied, before posting the next revision.

Thanks for reviewing the binding.

Vinicius
