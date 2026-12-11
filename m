Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980224;
	b=2gGuauWQTI/rhKo+C6aZ7sgH4ysuk23SAE/g4uG1s/perz0TOdug2492I787KYivFXeW
	 rIyQ2mT5TUUlf+haUkYFliEU7zi95mXK8gTs2kM4Bza2Fq1DYoULhzvDPsUYsUVZ6+aeM
	 QT2bgMeac42M2SdOK8jXS3BQGv3IwGQmj/Rdfk4h//SfMYfGl61PH+TkSZZDivehdPscI
	 Eldar3wm46x9yCpnuK2QoeP4d/uEe9tPht79ZW7fGc7S84ECOMyPFeBwRRWDv+TIp7tEA
	 A+NGu2xHO/abTIM6hz0L5wtrRXrjVyfWD7nnqMdnlpMuHNcgfZ5M1cgVOe2CY4j8miA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
	b=Efk/CB/Z/EQBdLgm018JkN7SUc937Z64zgxO6C0MWp7sOign2hxLrnp25xa1FrO7K0ZG
	 CKfn2+g9eSGTjmrRYI+ppmmfbqQLboNQz2093JV19Ec71YBcXirpitBgMhlgCy97YeLpp
	 EXAiKLaLQFgbzStnT+kJUjyZHbo8gXTSrvyusnmo9hp057f8ODtHeYEtZwunFTnvlQ8zU
	 5FrIJPx6Iij4z8s8eJmP5rFAGKMvAGKTceglIHM/p8KqTS6WD5wLK44HiO4Z+b4eTz7kV
	 znV6AfoPbzX0GvyX9hTSS0bbvPl02d/VOAZO6I9dbCuwl6/oU0raC9kkzOVtkqOxP7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=SICU1Dlc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE936606A331
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 09:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE936606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=SICU1Dlc
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5198302d38so80227466b.0
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 01:10:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980222; cv=none;
        d=google.com; s=arc-20260327;
        b=VwWBacPAq6NdFbuCKkU7Mu9SS2Yo6293LwfJZPRGJYOjAT23UojH8Xj9ZS2POHwwl9
         1V3oO7NpcB9WYlSlI8nKb8fNE/klaKeRrPqwFajUmibJ5ep0LUHaKl6W6hJvvtK2Jxfc
         UCotUlEloTNmhVbtTOiBvz4EULblVI4FJ86W/+QBCIgqmnXiu0HIrI9MrzKmMFFNmm4q
         SdHzQb8lH3Sbx3Cscwsxb+qbBnJOcymU+RzVEpDC0319T7GAoSHcubgMHmGQU0+gRE/p
         oJmaCUDsa0ExSov624vUp7qTixvZbdSNdTj8TSHJdE7mIKU9P6htzE62wYIiSir3ma/5
         WXXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        fh=IUZA8GrC++7vaFhRX/J9chwGjUdBHV94z8Lurd3Aaqg=;
        b=eMu4J8f2MNhSb48dg1tH9RDf81DvluV9C06/WyFsIdkc2b6vPtfYbhrRIrriN1gTje
         o/kX+SJuI7D5YBzXXQBAIVb5moyYF5IANHOWbvfJ5HbF/KcU2dKuIxL55T980j/T9cYc
         T5MUlbVDPMito7F+BFIt2KseZQB1J+xc8fAsbx/uYAXfDru4GB+y/agryUDz/K2RxAB8
         z6/RfkcZBEthkEFaSkCeYrxefNYLYkiRCJQK/W17kTVWfrI2js6o69JyEP87fCGThQYb
         hgLNcsTb/CVhW4DyZZ7gcaMC9O+oYhISPSwNBTMTsz6SaLMMrO1bd0jsiFYptIs9R+Ow
         e7Jg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796980222; x=1797585022; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=SICU1DlcOUCGVFGPrSLD/H8TR1sTS7GDyDs0frTx5niRSNwb3Or4yKVJvpj5rWelEp
         avlI8gqrUXBmLA03S+MMi5J8nTB6BQ83bJH9cI9nxHnYL8kLjdy/yb7bxGjXv35VVhoP
         zS78nz4wO3RuXiLy+xQYzyOlSSmv+MdBtwKp3t5V+KcyrWskeiNemTxbDABzQ8OTPBiQ
         z4mmgLuCVtMCqOhCX2HwZj+Jd3WXhEMP1ncaPI7wJ3FufkMxjVCcjNNxomBDtHpG6pRB
         KMgyFkHYDJD3zbUBCBf6bB5TPRa0zeUTepFS3JxKGy0xOtOHR7gVFOmgvuHFJVHpUev6
         ltnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980222; x=1797585022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=V7b1rgh4+Y8bnXxrajWHls4zae645Xs7HDNpodvfCYoxQalHzUZFRwukJKJsP2OYVK
         y1Oyt5XScRypSor5RtDKysVMyK0VFcpyASKVTEFUe+k0UarObfLgtgmuD6+0mzlDcIJE
         l1vxeBzbMGN98+EGMRDVB5bjBzFncsuGqcvqErwMIRFMnGkZYClE4EwfEKmuLh/12ksm
         p/LB/a9ZlskQuIgNy9Gg5cqaGZh2gbZybBGGEx88UVzw2+ZkAsmFmoMi7rJ8exFFTpP2
         ycAFWQsYM6l3ZIQ3J9qfbntO2E/DTHijkoJPS3BWbY+fa8lLC/sVrJhhSgQDy5qZngxc
         ViDg==
X-Forwarded-Encrypted: i=1; AL+hErE7vyrhi5q82FPUg6XM6vbRr1G8LVuSaTJu2LqiV1Wa8O+qMcDPhnaAtIvzMhHQkIzESnFpaKUgBgegzA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH9W3ITkc7w17cATvf2PiCIeQ+BtAspwvpJThymF1TUlfryfEb4
	Vc+qfor49brP6TRm1webzah6D70kStjo3pqcxKzmOs6qNDl67fp/i5CQvn7YomPMqa2Ks0719fS
	/8RysKq8VbUJAnkjCr88+7sfI5Pd9EZ/zA3iy/vX6vw==
X-Gm-Gg: AZFdTZeWRqfFJKPF24xoBgcOt5me5KSmyx/eWZxzG7Qw9hfYKZOhH+UUxyKNJNmcUwb
	00hosjftiK/QOuBPbjrwdQrPwqtfySGJ1glt7pn1MqaiQJs1XO6PBh+QOV2OZYcQaE2Gqj9wQXA
	qefAaAehRsnJf93q+TM/WuPazPxCztWQ36g3pNjdxTJTSk8LUdrC7NYk92ZJEEIcQn9tyLHKHwx
	nGTdtIxBBRAzPJS2ChB4qCjygELDf2eCZ0AqKENAeLlbbmIKz8epJHFJN6STWeIjMn/9DcRq5da
	pooPZQhFvdyKbMYtIvYgHuR1b1aZjrtJsEACOihX4iRtAzIcnfboaBWp1m1EXiklh+Uhcj0LSdv
	dyHyGah5psz4+LARQVef565ePqrzxPAB/ekUNoJZo4ThKXu/3Qs277PVmqBpTV5T2VNq4ipScyx
	1iQApPu/oorOHN1UQ=
X-Received: by 2002:a17:907:1ca6:b0:c55:48e6:d65e with SMTP id
 a640c23a62f3a-c55d11832d2mr117359066b.34.1796980222192; Fri, 11 Dec 2026
 01:10:22 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net> <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
In-Reply-To: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 13:10:14 +0400
X-Gm-Features: Aa3M54rvlOczYqxT9M0pokKvRL9DK_2gin0uIv-Gh1W5u17n_U9v6LQKilQPzkE
Message-ID: <CAKTNdwEZMaXtS+qdG7Z=XqERJvVWcaKaCX+inXMZ2gb2TfCNwQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform devices
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Romain Gantois <romain.gantois@bootlin.com>, Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>, 
	Jia Wang <wangjia@ultrarisc.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Giuseppe Cavallaro <peppe.cavallaro@st.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, imx@lists.linux.dev, 
	linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Fri, Dec 11, 2026 at 12:49=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi Alexey,
>
> On 12/10/26 09:42, Alexey Charkov wrote:
> > Close a running interface on shutdown, so that the DMA stops before
> > kexec hands its memory to the next kernel. Do it in a helper shared by
> > the platform glue drivers, as none of them but dwmac-sun8i has a
> > .shutdown callback and nothing else on the platform bus stops the
> > controller: received frames otherwise keep landing in buffers the old
> > kernel had posted, until the next kernel probes the device and resets
> > it. Leave the PCI glue drivers alone, as the PCI core clears bus
> > mastering ahead of kexec.
> >
> > Don't rely on userspace taking the interface down first, as kexec-tools
> > does by default but not with --no-ifdown, nor an initramfs loader that
> > issues the kexec syscalls itself: on an RK3576 board with the link up
> > and LAN traffic flowing, the next kernel then fails to unpack its
> > initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> > frames sent after the handover found in its memory.
> >
> > Leave an interface armed for Wake-on-LAN alone on power-off, as closing
> > it detaches the PHY and asserts its reset, while a running DMA is
> > harmless once the power is cut.
> >
> > Hook the helper up in every platform glue driver, and call it from the
> > dwmac-sun8i shutdown callback ahead of the PHY power-down there, which
> > leaves the DMA running.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet =
controllers.")
> > Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
>
> That's better, thanks.
>
> However I think we should split that :
>
>  - Send to -net the new helper + rockchip using it, as it's the one
>    you've tested on.
>
>  - All the other glue conversions should go to net-next in a separate
>    patch (once this one is merged in net, then net merged into net-next).
>
>    We can't test on all these and having all of that in one
>    patch will make a potential revert break RK again.

Sounds good, will do. There are also some valid suggestions from
Sashiko, so I'll resend v3 for -net with those folded in, and then
follow up with non-RK platforms separately.

Best regards,
Alexey
