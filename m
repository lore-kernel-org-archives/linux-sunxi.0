Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795883353;
	b=vdP2zSNtxCKpshGcNv9hCZElHQVxesD1IpAvz2IK8haF21FgCuu7F8+6tsq/TvUcHaMg
	 APOZYi6Rj0ke758HwByNomFvlZVGLLMqLJ0+pF6Xpam+AEMbFUucNPQZA55Jq5dcCB5p5
	 lEQDVcS3l/bcZlG8fE5eNExjMkx4+1K65BFaH2HVzQfHMgb+aC3uMjToXO5WheaG/0hz1
	 BSGTaJ5qMYP09ihPvJN+UDPdRnXyXaAIMn9QNXLLHljE4E5V+a7CZZsH7l+Z1IO/9NzPq
	 YS/dOdO9YywLerwOgJxoSuuwiRq6knhucbcZ/vcmaJ72G9JHahz7QLDsnTpAwP6Ngiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795883353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DluxFtlMNRoUKWvupun2bed9YDR+SDe6lRKDozU0OjU=;
	b=ofN1WdINtdJ1wml+YE1p05Wtlb4AADYjXDebsQiFExIRVwc+bRwiBHrtPQab7GoXOeJn
	 oeKjqdq33OyADrz+1CRt/2pmjeR0q08lypUPym98eDbozCoyhMJjou3QrMfKCHDw2IfcL
	 o0NlGXNFkHA0NF6ompVecfA6DLEWgJKh8F/A5S5NNF6/s1kRGpZmyAp30UwfCQJCVw7Jm
	 XtzQQW6ftGr1IoyltRkqD7XwcTw3Q+NrVU4ASPs9TZj5T7cM5p+Sks6BMjwgEZQ31ZrCn
	 faoCTyw6XKHUUVKZqEIyjBHzdYk0ti9U56bhM/l7PGY5OBxviqMZQR9qTSUKtu83O9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVeV++Bo;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7C5606A31C
	for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 16:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC7C5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVeV++Bo
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso64487425e9.2
        for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 08:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795883351; x=1796488151; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DluxFtlMNRoUKWvupun2bed9YDR+SDe6lRKDozU0OjU=;
        b=hVeV++BovE2Y6vs+mZS+gUaPsutc7cW5MCIE6mr76kIdgSm3N83uJ7rihqABsu0LhS
         pN93imKGfQRGN5b2RDzzMYZSSvdEV+N5wxG4/KCxK4hJvAD0mThK/VdyYIkumykcWe3J
         OgHLixm9LVrcvXvetUXenXraqZglisnQ0iK6VYLluPwGYxj1OhGeYyvIRToZfIjXqcQp
         tWqTkohwa8wJhgBxcbON4rzmujD1BN4eyRRxlDJ3AwsiB7k8NthuakL7wzIzUysT5WWV
         vB6zRT0h3ryTJBCm9agH/HaxF/MzsE6pGhYhg4oHkJFOJ3UxaYSUGA89fNrRLOaYyWRQ
         iyvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795883351; x=1796488151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DluxFtlMNRoUKWvupun2bed9YDR+SDe6lRKDozU0OjU=;
        b=kWiRL51+9mIK6LjZvs2PFowkSLKKlNRKRTCSEpDrizXsKXqtaXUZeehOK2vMP8O2et
         UUhZBBy5V39arZgax75JWSE7qrfiAUZi2aQDo8Q3HSUeSVwptzBpM14s1vG1TrCPNKyj
         enVflcY3Cg+6K9ttAmplC0OBKbzyP86j0pn+ANS5keIkcyv00v5jA2YD+cjNkE0tD4a5
         FEaUCtxatk5QlDpGek/XryCqlTd6NyneGAnY50uOemTsa/mUIm3nNTaxdoqUvUD43wtU
         delOA2N3ZvYr8tA8w74+eatUmVoaYvWQGqoBTM5uoLnQzHZHofAgN/i1MNKWgnRpra/0
         9LoA==
X-Forwarded-Encrypted: i=1; AL+hErHu/TZVApyE/dQtY7RnfpGaJGRSx5KslKf1S3a3Nyy+Hof1dkDEvy0hfyiIuYHU0KQKEJOucZ2+uSOb2g==@lists.linux.dev
X-Gm-Message-State: APuU4Z8ROn0keWuiu+bJ7G699TyLVwdpRYh+yKz1ZDz2FCyHZB7d2ZAn
	HAI23e+iy/wBObMF8FaW8CnB+wrLS7VuwfriQgbBJB134Y9oW95x+Uz5
X-Gm-Gg: AZFdTZeClO6d9jLy/PfVc1Va+gJiIIgR9FzrdBbhmrMR8wS2f89+F2A5R00pYgPItz+
	/Rkpewt/QQbqwY6uCpUGo1ATjl66Bu0s7PIL5ie4vdmjkKLA2+EkVbO3fyvUqQ9WWhk9DofMJ3n
	IbGJx9RvefM+4SaE+LhXKA2XI1HWHRTlkUnImGDgWc++LmuV1cQeaUbU40UyB8Y1MyyRu7B46HI
	gKCuWN2Z+kHK8nwOMfWahacumPwYzK6bn5glG6O9LL7hhBUs2Fq+ifbv5AeYARleBznr64dolbG
	FtFZESWeT656Wvb6NHpVy5gBmd2UD/fcAEIzMHn6iMFj4WvmFPBfj14fj1NczbhwsOXIjXaAZ3Q
	0pqA7kbABohuKM5jQWXYEsvU2S8IV1wXaUi6TEJxwlVDVysIkOk9bs8QupIeyTM+bEbokS7J4Bz
	AFQDmB0lU8Tk97Za8awq43pnByCzw8b5d1CniSKRnO1vQhT6b01dulv1cxP8SJ31glJt3AV32wx
	Bn5bgzmSgZRAFwNXMvPn+qmwZ0CwpE+jqXUdzhlnmTjDDIkZPF1UPx2hfkUoHgs82CkYe3yJtpd
	4RIUL5bgeC3CxeutqjNrB00+eo+SNzfABHOYhpBXArI56LVzBdmW3Twh+pJw6ZR7yF6USQA5faH
	GK6oNoT/ypyvep7aWxgAw0Ak3xcMVQNU6iWNuHEqf5SGMUA==
X-Received: by 2002:a05:600c:4e02:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bb88811c82mr541316905e9.12.1795883351147;
        Sat, 28 Nov 2026 08:29:11 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net ([2001:861:39c2:e340:7966:a38c:a84a:d91c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb85399d52sm748927465e9.6.2026.11.28.08.29.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:29:10 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 0/4] iio: adc: Add the Miyoo A30 and PocketGo S30 analog stick MCUs
Date: Sat, 28 Nov 2026 17:29:09 +0100
Message-ID: <20261128162909.2534617-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128021144.67d1672f@jic23-hlaptop>
References: <20261127012612.1589039-1-romain.tisserand@gmail.com> <awluLgvMt9BN1Aj8@ashevche-desk.local> <20261128021144.67d1672f@jic23-hlaptop>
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

Hi Andy, Jonathan,

On Sat, 28 Nov 2026, Jonathan Cameron wrote:
> On Fri, 27 Nov 2026, Andy Shevchenko wrote:
> > Why a brand new driver for each of the cases?
>
> I'd also ask whether we expect to ever see these as useful other than
> for the joystick function.  If not maybe going directly to input makes
> more sense than using the adc joystick bridge?

Two drivers because the two MCUs have nothing in common but the job:
the A30 one is on a UART and pushes framed samples at 9600 baud on its
own, the S30 one is an I2C slave that only answers a 4-byte read
(value, complement, value, complement). Different bus, framing and
flow (push vs poll); the shared part would be the two channel
definitions.

And no, neither MCU does anything but the stick: no other inputs, no
commands. I went through IIO + adc-joystick to follow what the other
Linux handhelds do (Anbernic RGxx3: SARADC + adc-joystick), and to keep
the axis ranges and inversion in the board DT. But since the readings
are only ever a joystick, I'm fine with plain input drivers in
drivers/input/joystick/, as qwiic-joystick and adafruit-seesaw do for
their I2C sticks.

So unless you see a reason to keep IIO, v2 will be two input drivers
(bindings under input/, Cc Dmitry), with your and Sashiko's comments
on the shared parts folded in.

Thanks,
Romain
