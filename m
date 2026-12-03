Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305813;
	b=OLxmYRH0MFSszA/CPjrZtQSH1bFcINb4M+iMqqyVo30BIbtIjpfJrH+DklXpDZgWQCrp
	 x7QOl88fKjsathzr15Bu3nq2uHRRmIjgLA1gr9+ClOpWqgmb26OU37l4mYYLvbydnzceH
	 uthW2TpQbHZU4C54vYv98yl5WTbYONDYgFiDKe7e2N1OO5/EPrsuD8RYez5rybsX6/JAU
	 oREG9UlzXU1qwYvYa/qiF5F3HoiFo681/M48QQ9Gkyy9fhhGyKjl5hF7+/Rcpu2HWNtUW
	 5NgPw+htTG0LeDdVSNKBtDoocrbYSnXKMdflxgudPnmFkUKbNqISBwTV9qblp5BPFEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305813;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DsUXcDsSy3cp1igH3vSD2pL2xcP9J6eLVaM1lQ2nzYk=;
	b=rGpR6IST29LoX+mPEwGnlom8rkhc2BqyczbZm8cFFKM5W/mSpTM/SeKb3svXZ7NpGmBk
	 0a3fTqdMGomqeVb4j5DjZbZ/eWmMLrtQ29yJ48pjBiJ1+LKRrBzRSIpUFirnzgP9lp+dG
	 G5XcKp7ci4b7lfwP+TuAJbzzs17wStuKuZUsZIVjMudXC7OOfK+JRNKlPXMiMpPMiRXzA
	 QPCh7vkqltwXyQczQlq6jcokZI5kkwoRnYWD0efb6WrT5rVXz+GKgO9NQ9llkkMpvY73v
	 nFm2tjg1l7Voij1MBa2ZPLbc1qn+K1Tl/8ttTL5zO9T0db4A5o/WWhsZoxeWR65eKpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXlzvuXV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4524C606A330
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 13:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXlzvuXV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E69BE1F00896
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 13:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305812;
	bh=DsUXcDsSy3cp1igH3vSD2pL2xcP9J6eLVaM1lQ2nzYk=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=aXlzvuXV7Iv2gMZlwdah+HLIfCx3aWwOcHf89Ynwp9lNPSk1fKv6LC+CdXq6R6wXm
	 sWynP4hlx2DNX2JRNNguavTf4iRUzdkQmPJ5hC4a8U2Gl2xA2ghDXQGiIjWbX7GiSk
	 5e4/v6r49yEeDD480Oyyi1vTaC/g/hKKo4ioOmOda7BmDNTce9Oce9y1aTYwwEsWh8
	 mVQbLEF2mEQ529WQK6clf0lxNsVk/RErHOWamMviM0a0AmTjoz0Xc/GaqukL+Vkx8P
	 b7RnTVnZcN4T4FKe+Bm2gYRImezZ1vm2WWO05HzCxVnh5hS08FNBcq+gY7XCnl0xq5
	 vBkE/0zVn8DZA==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3afecb19877so6182001fa.2
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 05:50:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErENSO7diMahMetfZI2dlEVPsdk/6imHBo3ugzsxcXuPlTelDLrj1c91qezhM0qq9FEP+CEFk0aYT0LnHQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+z5RBqeECFCQ+swNVftrF6m6zl+4kWT0W6Y9yvvcyFxH/FygKH
	u1hx7j4nQogHG52BLLp15eRdN6s2swqGunyZTGlPKxX+mBDkwznCYw3tfFiss/bwjorsAo+L2vG
	T5VEAcE+pm4od6NG377hgcujU0Y000Y4=
X-Received: by 2002:a05:651c:991:b0:3ae:25c8:dc80 with SMTP id
 38308e7fff4ca-3ae7f9e0d68mr131543791fa.14.1796305811427; Thu, 03 Dec 2026
 05:50:11 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1796286447.git.lee@kernel.org> <3de6323c3365658d81976170b9ea1460d9033f39.1796286447.git.lee@kernel.org>
In-Reply-To: <3de6323c3365658d81976170b9ea1460d9033f39.1796286447.git.lee@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 3 Dec 2026 22:49:59 +0900
X-Gmail-Original-Message-ID: <CAGb2v66811iCcVvaZHQQohBj7O4djyeZUkwH4DTwYC34GoB0Dw@mail.gmail.com>
X-Gm-Features: Aa3M54oPOpeb7RtINRoUbH2xoGlDrHJgob7WfEMziYOa02wEpy2VLMiX4c96U1g
Message-ID: <CAGb2v66811iCcVvaZHQQohBj7O4djyeZUkwH4DTwYC34GoB0Dw@mail.gmail.com>
Subject: Re: [PATCH 08/10] mailbox: sun6i-msgbox: Synchronise IRQ during
 channel shutdown
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Jassi Brar <jassisinghbrar@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	Philipp Zabel <p.zabel@pengutronix.de>, Samuel Holland <samuel@sholland.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:28=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> sun6i_msgbox_shutdown() disables the channel receive interrupt and
> immediately flushes the receive FIFO and returns to mbox_free_channel()
> without waiting for an already-executing sun6i_msgbox_irq() on another
> CPU.  Both contexts can concurrently read MSG_DATA_REG(n) and underflow
> the FIFO, and the ISR can invoke mbox_chan_received_data() after the
> client is torn down.
>
> Call synchronize_irq(mbox->irq) after disabling the channel receive
> interrupt and before flushing the FIFO.
>
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1fd=
2f9
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
