Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178160;
	b=mMBOX7S7sIk3Lt8smroZnxEeB2N1uNwM4eJZRQxmx2X+4VkTMo2q3FU0Z21JoWT1l9kM
	 nXZa5UNZ6K/jaWq0DK2Nn8toniuEPBVmEUQr5nXnB7/8SXXO0zWusdcN7/wFwH6aJEHsI
	 Xq2+CPBbdsrfVPQdaZJtgSG3VoQSLovijv8AFqjGBZTm/K0632ky8J8Y77FmgFzgRoX1C
	 GsWdVmlx/6rdB6oxgNPu/6tGrOMaXGoo4zzO8vD5ZLWfIPRoApXDVMDOJt+NaxZVmgVyo
	 sw5cX/N1+OGcBTWakH2ecLj3xEY+0mvpjz4VttAzEIxpmhZCCsKwQjYtwNl2/6VNZ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178160;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=leLRawasiEwvFHYmWRZfXxvIV+GCviuXJMmBGSjIgVo=;
	b=V03HaYX+I31Na/pa4jTJXXTJSB5l5Fun64LS8b8OMCjHBRETRMA4D0gWIoGqPnH4Vtce
	 cpvydKBPy5glkCLsmgUdLAXPttY02Pa81+eCr609QGKAQHw/ra+saW0oOZo3ocDIBzT7o
	 Rd1Ucic5++IV0BvFJTlC/jsbLb+5X2GKhv+jggXjR+O728Z23kOM3uBo96lYU2IVZ+sk7
	 cAmilbW1v/Mj3HfFt6JiNgObcC3TWFVHg6tDzs0F9ZApvY32Qor21R1rJSRQ+6Pgjbi8I
	 7OLY2p3f2ysC9rkeihV8xbRS/QAe+f2CwvI2BAx87ftt2RdKO0o6s3X4DdezavO4bMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIsKomEq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE2C606A336
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 16:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIsKomEq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F9BD1F01569
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 16:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178160;
	bh=leLRawasiEwvFHYmWRZfXxvIV+GCviuXJMmBGSjIgVo=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=aIsKomEqyysaFJRsH3VF9gi96GGuhzx0ogmcozDL0pvjLHDazMW0nGUljTgiIqMc9
	 3cfjvsseaptv6jpTt27fvejY/uY1qYgCfz/V4Warg4CvQxxhX/EpEaDzciuvEDn0GH
	 fIZxMOYMk9RiwaGGwOQASTmpMmsnmltScG5Gl45I8Ygbzjq5dMnaK0UaN3xgBSk0Cz
	 aHPbBl8BYUileSkeNg+DaBmJDDX8oT74/PoG/0TfeUe+pLTnzno4+KOMSCEuzKMKRR
	 1mIx+F7IxKrzAOU96HONn6QuNlush7xOgGf7I9u1dLLvz5M0+OINUXWckAGDF4/1AR
	 6VV1c/PMzdoFg==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so21567301fa.0
        for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 08:09:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHAjtbE0cM3T84KLSGEHbF3Q3C7ih4CAGF1pm2q8frdkKLN1akPJSWJWPJwIcnor+UeHRPRV8UVSgryoQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE4rc5MpPAe6MmOJoOq4lkfv9AN92osvETfvv5lZpjv616Ndk5B
	2t3ZIaiz7+7jHofp9kLyAuGh665rXj+mt676kH5AIW2Yf9gUxnn8GYfdQvnux/fjTxqJsDozXaB
	gmqybKYdDIo/+np4UZ2DwYR+rtPIJEvg=
X-Received: by 2002:a05:651c:25cf:20b0:3b4:7f1a:d09a with SMTP id
 38308e7fff4ca-3b47f1ad289mr6828151fa.18.1797178158535; Sun, 13 Dec 2026
 08:09:18 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213160241.3094679-1-lee@kernel.org> <20261213160241.3094679-8-lee@kernel.org>
In-Reply-To: <20261213160241.3094679-8-lee@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 14 Dec 2026 00:09:04 +0800
X-Gmail-Original-Message-ID: <CAGb2v6645PO9cjsjUp1Ya3nVtTfzhkWMson46xrVGWSiBtHqRA@mail.gmail.com>
X-Gm-Features: Aa3M54rdiP6W1uH-By79gGSKqCrFo3gdaA8d51Gjt2LjLvC5ww4nZXEyRrItbF4
Message-ID: <CAGb2v6645PO9cjsjUp1Ya3nVtTfzhkWMson46xrVGWSiBtHqRA@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] mailbox: sun6i-msgbox: Synchronise IRQ during
 channel shutdown
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:04=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> sun6i_msgbox_shutdown() disables the channel receive interrupt and
> immediately flushes the receive FIFO and returns to mbox_free_channel()
> without waiting for an already-executing sun6i_msgbox_irq() on another
> CPU.  Both contexts can concurrently read MSG_DATA_REG(n) and underflow
> the FIFO, and the ISR can invoke mbox_chan_received_data() after the
> client is torn down.
>
> Read back LOCAL_IRQ_EN_REG to flush the posted write and call
> synchronize_irq(mbox->irq) after disabling the channel receive
> interrupt and before flushing the FIFO.
>
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1fd=
2f9
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
