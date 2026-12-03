Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796328594;
	b=n2L/tS3kCtyoYa4os3/PYZ70XlZSwrI9M/KldpG7PcMSPF2qEV1JaK0GHjCD22lLmOmL
	 q/Fen9iLWYWBigKwyIfW5mZG8Od+cuTc6pPROjSeOTo9EW8rvWvWR5naGJYWhIG7eyIoI
	 yraVF3OEWxdcRhzlyOAzPPd63MCx/C81ASQy7yV+nFfAibeCMLOhUFNCTIyXrtEpt0Dga
	 ygNu62s1btiD63z0JYk98PSEvSfCrQAVxSqlV2V0n+oiBJWBwLrEvj47Y5KtkrwTd5Sq/
	 jzb0ZAennB2wamF/YhRkiq4+bnz/PXNWON5lQhX6O9JM4+sZeGGTMu8gm8MW6fg1Jdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
	b=MzMPRMCIb5hlnfGPF2EW3eC6uvnXko1ihmk4bQjdL26/3NH18taedcJ9jnUkIotZ4x5Y
	 vqz3R7CGnbzvPiTWUTShP+Wd9zwW11UuoOOKbsKm+ruPQ9WNNSDYG9/vVHVbOBEldPiLL
	 hsHgu9qZaR7jVCFQyOqUSSjxEjqvEKxdwc/dqpqWVei7gv4LEUXsxD4g8WJ88bb9Qw1sK
	 DZwEPtbwMAm1tfURtH2UWKmuMAJxe1jzNaThUHL5k7U0DIUAEmkk5YYzIn0g/a7RAeqAh
	 NHpaBWlKtiVeiLHqWOqkT7geHIUgWR2w08mqEU0CYN8ETOdohnO9ITIVZJC2BcqgRMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJ6r8qGM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4F5606A333
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 20:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C4F5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJ6r8qGM
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso40189241.3
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 12:09:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796328593; cv=none;
        d=google.com; s=arc-20260327;
        b=JO5TCAOMIngqsPBoQCjXZjcI0gus7keocQz7okWSZNMT41V8Hm+09U3Smyxn7ZVLxt
         iGYk3y1DQoR0IzTuPH/bnTDTWoLHKlvlJF+7I/wkJdPjCJJHAv2HMtxv1O83rpGu7mX5
         /oO9a5tiV5zrcD4YtsTves3mpSV53SSgy+wQkONml+KsVarPWc2B7vVCEc/2GDJtkVCX
         sbmNOi2pt0et5RD4LINbtMbocKkQJZQnEloWFG1PLP4ldhQ4tCpT1YSUd371zJmcorEP
         sBXbBPZTxDocZHYOE5gfcJKdpzrCPQhE+p50yTUSTrd4A78Q3rwKEduD7XnMpR/RUsFr
         vRJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        fh=CSSzNaUOs+Z0ifOg0JUObLfZoX7bfODqtn/ZV/09YNQ=;
        b=Kk4oMwtZotDzjFBelYq//4T8CdC+T6om4PHiZAyo4CU2zal1x5mxMBrAWZBNZQA1ay
         jmAruZt0MRijnuF/EsujqnTe7okbbbhgzT6apZRw1L3NwKkCSMjG5jYHEDdGMuTv+mTH
         p0DYCrKcDHi5ZL8Q+LIaHO8l8fpbxVz5iNvzWX5tf0RkO36HGwO6QZ+KSGYmyWPWisfF
         tgJ0HCEwzXZmDMlBb+WJfJ5JoFifwzS931jBquQIjObyL8E/r9DgKQp5vjRtb6NmoHa8
         gQ2WruFx0f8Z95+oHtuxoQFtqHxMaE1df6j+OGRwyVllFuQPVA7lBQuBy4RY+SoORSXa
         guLQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796328593; x=1796933393; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        b=EJ6r8qGMa3vxmusYhZL1V1eU/yS7px6tJeYNaFdXC+AwHQrWGGErgqs0TMc9mLaHQG
         2l0o4sYYsNj3Yf0nUdOxAEfmnB2G6hxpDt1yRnchg2wiv8G3GfWlxphxE0fzyDqZ5+Z9
         pa/U0iP6f2huq2D1EBwgP82gZOOa9rwv3PvRFaHFmnVnSyZkoNUIXjXM3LO4ocMUk1fF
         pkFeVmj+le91ft8+CMaCdSCTyudqF1OmAULOZ+JmY7D6ZZ5Dl47B65241NiOqy9QAMaB
         WQO4JRofVCDPX70x+8mZXRWPQupmUowlm22ec8w/MuOUWyyEyORjqKKhwf3Vb2PokLOW
         gIGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328593; x=1796933393;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        b=iJns6puy7A6yRZImcJvnpILck66HtbSGbAAWXxREnByWtRa6sthF55ycJx9k213ad1
         mfg82hN8ir+DegHLN+oBeOWGAShQWAuFTEAVtsrSSPiU00VWPM9YnjB004s9nRnLOwk4
         Q8WzeN8cCcZqE8sNrydPD5D4+vuu+p67MlNTHMPk6duiOcmf3/45QO9XYG/9BqirIEbS
         gKtrVaEyuZ2yUGRnheshyBiy7GjAbhcynrW9d6jQ+84u19c1uFZGqqN+hCG6rHkMNq3F
         GfEKI690anYsOUfAsl8LQT0s3pELOz0olpTe0ii+FREjvODjhf0XnEQN7a+wJe/1+WRK
         IxKw==
X-Forwarded-Encrypted: i=1; AL+hErH2HOSYlhBbb8uoBx0KDVi5XdA1toywnGgf72xOvJLbKgBhJF3O9nSwKBUBvPjQnf9GKOwy5724GOmQBw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/g0Z9CYB0GwF2Ccr5JHVgiQCJsAAdIWjIjuZTvDIk9USXC7nJ4
	KjmZwJkiAg1vrYBymCZ7sFmz0wVxEN1V+BTS19Qxfbmh7SnUx523+kb2OnM8KWXI9NmMslGrQTv
	eZvLEDfZ7JBGmTokFEjXItnWcNkKDhz0=
X-Gm-Gg: AZFdTZeiX0WYiT3L1iCMdy6cp7a21MW06WdW+V9it8bDdCPMjgMviYyepT2EPY0IyuM
	ugtq3M4IH1JtwLIZyOOtjG/ZIcxA8TcZ8A9KuPiV/wo0kBtk32tPP8xsyNdFgD0E2IJE7Le9z58
	LJ7f05fcsOfhsSYm6QlJoNHfhziInLLJiZDwNA1ZyrwKduBa3ExW3L+CskBTFYw8pcTCH9tHAJE
	1UCXiVYZtpu8U33Z72zvheMrH8nbqBj0PASOoMTazd6aynqR7zpI+MMdlNUfhG6dlOnhWck5F8D
	KJKe6JNJOVx8DpWk6mPZwW9gnOwPeSAZRzwUOA1kXvJXa6wrrP+jAMbhdypElKSMhzs3loRYNiD
	hux2w6y9bDCyyrFinvH8XuC4MmZYMwSA7Yb7Dl6e+bTB+wQKgutbEOZ2X+dxbU9rNoN5I5xPeRw
	KwKcqPXIjSywxHkgjbxZBDHAyPFZVxCJ8r+HdxVU/RdDmXpmPkiTfj58TxelBe9Zze8HCVU3q7C
	g563I9DXW2gMYDx3g5w1KeqiVPBvCFd/l61Sr2hahDpq/42Ri6s
X-Received: by 2002:a05:6102:688c:b0:7cc:2086:34c9 with SMTP id
 ada2fe7eead31-7d72b362702mr33150218137.2.1796328592908; Thu, 03 Dec 2026
 12:09:52 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261115-submit-rawnand-retained-handle-lifetime-v1-v5-0-cbc49c5c5e74@gmail.com>
 <87v75tc7i5.fsf@bootlin.com> <CADvTj4opS_oL0AZjL=eBArgpbqtyH-MQxxSC1KdTxDm88OXpKw@mail.gmail.com>
 <878q26k5g0.fsf@bootlin.com>
In-Reply-To: <878q26k5g0.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 3 Dec 2026 13:09:40 -0700
X-Gm-Features: Aa3M54qHvYpFHYQIjNc5ceWZrbPYnHT48Se0p15z3IHlqBKj54D8I5FNO--Xvro
Message-ID: <CADvTj4pTU2MKhv5Wzg98hQ73ksnXDTa7gOs+moOqdL-pfPci4Q@mail.gmail.com>
Subject: Re: [PATCH v5 00/58] mtd: rawnand: retain chip and controller state
 across removal
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Tze Yee Ng <tze.yee.ng@altera.com>, 
	Richard Cochran <richardcochran@gmail.com>, Jonathan Lemon <jonathan.lemon@gmail.com>, 
	Vadim Fedorenko <vadim.fedorenko@linux.dev>, Yuqiang Sun <izaiahsun@gmail.com>, 
	Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Bernhard Frauendienst <kernel@nospam.obeliks.de>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org, 
	Arseniy Krasnov <AVKrasnov@sberdevices.ru>, Boris Brezillon <bbrezillon@kernel.org>, 
	Brian Norris <computersforpeace@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>, 
	David Woodhouse <dwmw2@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vitaly Wool <vitalywool@gmail.com>, David Woodhouse <David.Woodhouse@intel.com>, 
	Russell King <rmk+kernel@arm.linux.org.uk>, Mike Rapoport <rppt@kernel.org>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Christophe Kerello <christophe.kerello@st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Jason Roberts <jason.e.roberts@intel.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Michal Simek <michal.simek@amd.com>, Mason Yang <masonccyang@mxic.com.tw>, 
	Ramuthevar Vadivel Murugan <vadivel.muruganx.ramuthevar@linux.intel.com>, Lucas Stach <dev@lynxeye.de>, 
	Dmitry Osipenko <digetx@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>, linux-tegra@vger.kernel.org, 
	Stefan Agner <stefan@agner.ch>, Thierry Reding <thierry.reding@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, linux-mediatek@lists.infradead.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, Heiko Stuebner <heiko@sntech.de>, 
	linux-rockchip@lists.infradead.org, Yifeng Zhao <yifeng.zhao@rock-chips.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	linux-mips@vger.kernel.org, Shan-Chun Hung <schung@nuvoton.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	imx@lists.linux.dev, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Han Xu <han.xu@nxp.com>, 
	linux-renesas-soc@vger.kernel.org, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Kevin Hilman <khilman@baylibre.com>, Liang Yang <liang.yang@amlogic.com>, 
	linux-amlogic@lists.infradead.org, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-arm-msm@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Kamal Dasu <kamal.dasu@broadcom.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Vladimir Zapolskiy <vz@mleia.com>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Paul Cercueil <paul@crapouillou.net>, Maxim Levitsky <maximlevitsky@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:46=E2=80=AFAM Miquel Raynal <miquel.raynal@bootlin=
.com> wrote:
>
> Hi,
>
> >> Maybe the problem is MTD refcounting? Maybe the problem is the devm_
> >> orderging? I don't know, I haven't looked in depth at all the
> >> patches. But the current approach is clearly not acceptable.
> >
> > The issue is what the MTD reference owns. The change in [1] defers MTD
> > core cleanup until the last reference is dropped. In raw NAND, though,
> > the mtd_info is embedded in the nand_chip. An MTD reference doesn't
> > keep the driver's allocation containing that chip alive. Reordering
> > devres cleanup can't protect a close that happens after detach.
> >
> > One way to keep the fix in the core would be to give consumers an MTD
> > object whose storage is separate from the chip. At unregister, the core
> > could disconnect that object from the driver and drain operations that
> > already have access to it, much like NVMEM does for provider operations
> > [2]. The driver could then free its private state. Reads and writes on
> > the old file would return -ENODEV, and close would drop the reference
> > without calling the driver. The main change for raw NAND is that it
> > could no longer recover the chip from the consumer's mtd_info by
> > assuming one is embedded in the other.
>
> We already have helpers (nand_to_mtd, mtd_to_nand) doing that, so the
> transition could be rather smooth. But storing the framework device in
> the driver data is very common practice, so there must be another way to
> handle the problem.

Those helpers give us a place to change the layout if needed. Embedding
mtd_info is fine as long as an MTD reference keeps the enclosing
allocation alive. With a devm-allocated nand_chip, unbind can free the
chip while an open file still holds a reference to its mtd_info.

> > The other way to free the chip at removal is to keep the current layout
> > and have every consumer drop its MTD pointer at unregister.
>
> There is already an mtd_unregister* call, so that would be pretty self
> contained.

Unregister already notifies MTD users, but it doesn't disconnect the
pointer saved by mtdchar_open(). Even a writable fd that never issued a
write calls mtd_sync() on close. On raw NAND that takes the chip and
controller locks. Skipping the sync alone wouldn't fix it either:
put_mtd_device() still needs a valid MTD object.

> > That could
> > work for mtdchar, but it would also have to cover in-kernel consumers
> > such as UBI. Fixing the close path alone wouldn't be enough.
> >
> > A shared allocation helper or a per-provider reference, as proposed for
> > SPI NOR [3], would keep the allocation until the last put. That's not a
> > permanent leak, but an idle file could still pin driver-private memory
> > indefinitely.
>
> What's the problem? Isn't that normal behavior? If there is an user,
> there is an user. I don't get why that's a problem.

It is normal. By "indefinitely" I meant that userspace decides when to
close the fd, not that retaining the memory is a leak. For r852, it's
fine for an fd to keep some memory for an ejected card. What matters is
that it can be closed safely and can't read or write a replacement card.

> > Waiting for the last put during removal would instead let
> > the same file block removal indefinitely.
> >
> > Would it make sense to pursue the core-owned MTD object, so an open
> > file can survive removal without keeping any driver-private memory
> > alive?
>
> You can try, but I will definitely discard v1's idea.

The reason to try a core-owned MTD object is to keep the controller
drivers' existing devm_ cleanup. Unregister could stop new operations
from reaching the driver and drain those already in progress. The old
fd could then keep the disconnected object until close, without making
removal wait for that close.

>
> Thanks,
> Miqu=C3=A8l
