Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252201;
	b=tuxbhKa4OjMYI7pJNNWgCYt0JrQA6BpMg2l6MOptsEW7nPVWZfGg12uSKRf81F9+6MFI
	 o0BW2wRQI8nP7SGYeB6Ud9JULqFXbQSxUTjsMaDio6kewTqZ8Djpu9FY+AceNEqrF4fSv
	 xbwG6EblpYtZXaTqa4XymNjy8ctheVOsLrdBbTOs0CMZTi8HxsrCdtcEmIKThjDl9NNQv
	 OpKLP/otXNj776Kjcw/oAn4k4F/vnad5kxuFP7w7LXHU2DyXh+NRgnlZYp3SxpbbPHTgU
	 tsehVsMEp0tREhGEV39HV0A7hdGY32IS+fj/BDoz4JZ8t9hMQJlT8Ei6ifP6R0KTFlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=4usPHy7TghHbYVqKazM9Xox5NfvMGO4Hu3JnDmGawS4=;
	b=O4JLQzz4Shvkmr8vDbpdSELQGOf4JKAbl9CDlJEw43eiQjYHNjXW2TFntQhg0jpey7Ph
	 UeBpwCV+sv9t/CJbovVibWkkOLI5sJF7+ahhqz56cQ2hK5lX0xwbDoQSAKLRB2C7OZKaf
	 ZEnr58G5/QyFIbCNQzESyvPckTc9dikL53yeI+wcw6slpaX+TeCVQjS8a8FzRArvOgKuN
	 6WQRBm7NUBS87TQP2yjxDBT0ltntKLsO8NSVWnJK7Jr9qqK7Xda2RtzqSY0cTC47QkH3r
	 J8op9iFriAfwtprWleXBrchkXK11FKru1SlP6e4Z9tk0IlS37plh4biih9WDC+NhniQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJpRVW+F;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DF6606A330
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 12:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18DF6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJpRVW+F
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c71ef500aso77121485a.2
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 04:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252200; x=1797857000; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4usPHy7TghHbYVqKazM9Xox5NfvMGO4Hu3JnDmGawS4=;
        b=zJpRVW+FR9CXcetoCP7UNn+jdec1WAXa9NEk3fSpNzbbtLxbNNYnUKQ7PhbV/hJRNe
         2CcYfqU/Hp4l4zbSIx5MLqFsDrBcr1f56/jVjg48FNQhp4uvhEEmFXoHG0aejudbJzNl
         hCc1IqOyKwvw733SB5v5wuaeZKqBUE7tknPGCLwKLVwi8L38ppjBk3Sj2z38TS9S5zxt
         ZnyXQCrvD7VnRfQthu49bgW2/0YDmgVOPyHIfyWONZiCGvlWEteI2KF/cH4UABq9OLdR
         72Ku1hJLKyh3AKJLwmYQzKt4X/F8cz5lwwwEBjHOeo2WcFgZ7zdsoWQMmdx/6WTBT8y8
         ZQMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252200; x=1797857000;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4usPHy7TghHbYVqKazM9Xox5NfvMGO4Hu3JnDmGawS4=;
        b=1IK3UAozrVFTHKEiO7EtyVZzEwjhBh28mozEeXzqmGuIJtat2JQKocRTmyu0je0mhG
         J6HC1ujOc5UwRq8qLlLWEKj4fy9exTa5zyhMMeRitpd/+qx+0ocFYmgp/I/aFBj6aIrW
         SlM2nXXFY2t0hj4UqQ8BjkU+3AueUjDpY1WmVGFycvNOou5LITWtMsfFbu16DBsXwfYq
         PDnZDoVbLZhJ2QT4LeTiC6mPOiBj1CLrAxABJOk0+EFSbC2rEkplpyfbJCvKD/eYKmir
         m2afm0cK14/qSIEi4E1JW2H9VjDwOJ6UOfgGZ6Vt0pOWcB7h26A5uK5P2Wo2KblxDkzT
         a9qQ==
X-Forwarded-Encrypted: i=1; AL+hErHhcGL4J3ekZmOKr+Y5MiGi4zsWigaODtfJOqaEc2leQ/VH6bzYhSvBjgy6cqx2WQavwg37232N4CY9hg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/By86+2E15sxew9jBt+1pTUPgPG2nOuKZQuM2T6A6Ig7HjaVuq
	hBllg4nLClrvkX/wfke2AeyEFlypSL5oz3Z0+mCub6GYWQrHFU28+ZCB
X-Gm-Gg: AZFdTZcq6FdDyLSfpkQkQQoi+YPXg0fepbXGb2TjPgWLaC+zD+gT+jwxEveLceWOKPt
	OPUhl18kxP1DnpCh+c2luoZHXJnhQg3yovmlcQpj9km/obiaaVrWkQh4xnSvwCZ1rd/RcCjc3Jf
	gmHq1RfZJ2JvqLU4PcZ/Eo9x6bkLsryzKCI0lyQimAILf9JwYruQVlirjk77XwEkU56TNwN/AV2
	iaWZmMkkx5N1Y5B07ES3ICZcdoC3oa9loB1xt5lF30FS/clR5Ruz1nCXyxMGs6JcbN2z0Ztlk6s
	xMIN5k8IhInxS5BQpBVtxT3O1ul2boz3F1XEwxqY9IyLs22cB+w2wzJEZREk1V3VZ4kmockjwKK
	5sMUGDzEeicVOSJIebwCzy4bedOIDwmQ0+2d+Sxj4HV3dp/+7PUKl8/HV7Ra4kYhNxoqDtSn3dd
	fsmTMhlZViBQ+pTyln5+sLZOfQoq6ovfKjtd6ImYrwkp4kW7Z3zg599FrXkU21dYSPoFJIM/u8L
	lCZrCHTgUiwN1iIh31t96JZw7+A6T5G5M3RBSwRjnJECg+Sco2ljRNqmyNFbURffgcgmaiEzqff
	GvP2TwLqu6LY0s7o+c31I1naiESW0yll3MTF/reh9G0za1q/q7ZGDAq8W7/UdbxT/MG3QMEVmja
	nmNAKgQ==
X-Received: by 2002:a05:620a:4406:b0:94c:92aa:f9c6 with SMTP id af79cd13be357-94c92aafefemr628043885a.52.1797252199940;
        Mon, 14 Dec 2026 04:43:19 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4c0828sm386826885a.30.2026.12.14.04.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:43:19 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: alastair@d-silva.org
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>
Subject: Re: [PATCH v7 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support
Date: Mon, 14 Dec 2026 07:43:16 -0500
Message-ID: <20261214-0315Z-a733-dt-v7-alastair-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e8a78cd578d1a1bd7dd8d485a8e427ac8919b88f.camel@d-silva.org>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com> <e8a78cd578d1a1bd7dd8d485a8e427ac8919b88f.camel@d-silva.org>
Content-Type: text/plain; charset="us-ascii"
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

On Sat, 2026-12-12 at 10:53 +1100, Alastair D'Silva wrote:
> If you post a v8 of this series, could you please also add
> `r_i2c2_pl_pins`
> here? OrangePi 4 Pro uses R-I2C2 on PL10/PL11 for its HYM8563 RTC:
> [...]

Hi Alastair,

PL10 and PL11 are S-TWI2-SCK and S-TWI2-SDA at mux 3, respectively,
according to the A733 User Manual V1.00, Table 18-38 and PL_CFG1.
I checked the manual only and have not tested the group on hardware.

There won't be a v8 because Chen-Yu applied v7 to sunxi/dt-for-7.5
and included it in the sunxi-dt-for-7.5-2 pull request [1].

I saw your OrangePi v4 follow-up about moving the board-local group.
In your next OrangePi revision on top of sunxi/dt-for-7.5, could you
move r_i2c2_pl_pins into sun60i-a733.dtsi with /omit-if-no-ref/, next
to r_i2c1_pl_pins, and drop the board-local definition in the same
revision?

> Tested-by: Alastair D'Silva <alastair@d-silva.org>
> # OrangePi 4 Pro V1.3.2

Thanks for testing. Your V1.3.2 Tested-by arrived after Chen-Yu had
applied the commits.

[1] https://lore.kernel.org/r/ax5oW1ggS9xOpUb0@home.wens.tw

Enzo
