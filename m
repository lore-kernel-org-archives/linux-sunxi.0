Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122136;
	b=tWkh6XAWi7kkFqjiNTC74bsbV689GgPRIhzVePq81tEQukwXBL93nPpSIjUnrXcFOVMu
	 hqSaUEeG9BAyPtXwhxry5SR2niOJ3Hpurqhq8nq2b+CcxP+FJvN9RK5GMfRYffM9o4Vfi
	 PQXdKfXtIwCXEjefFlT0hEOnbI8Jr3jC+zbmfcOfeHyYOcdSN7nnYOgiiuU9gwZh02Fpo
	 nBdjj5QRtGkbwnt2H8Qj/R+TXn5CMD9Gp2znEQ2/iksUMiWcICX9573v6NOR3Uk2nlUWb
	 7R+bfsI/vs5A63yJ6No/k/j8xWVdIyxa0Tijb/4NNjww1Zx1Bm+t5zomPNpDoszshEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122136;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IYeKsSdmEqHS/0KUPsKDK9aFdjOt8ztcD1HvRtkstOQ=;
	b=J3a0Spay3s+giPQdPHJOS+4KVtgOJHkQJAO9SXqbRSrVsDCgjhhP3pFvLvxpnpcxWbgH
	 SFa8txSz0iaHIujCoyrW7ynuo2XoNASZTGA0PE6YgFj0LGf9YuMjcTJc5KK3Imm+f21ep
	 sPLpXIC3eWkaOOmW3XldQeUnPzswrEetODGSsaGc2owTsnwivF7exsxagIo+/0Pm1MHuu
	 Gg4z1RLSbvwxm24LLe1JIFi89G3II4ApW/cX/GnI51huU6PUo4FzajKYnoWRG4w50R9GV
	 O7ouX2JY4hAuXxSHGENkm4fsjYW006sFc9KjuJMiuwF54+fEV1WHLb9zuZjyvpq0Y5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCqdzqPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B86606A32E
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 10:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCqdzqPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12C0D1F0089F
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 10:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122136;
	bh=IYeKsSdmEqHS/0KUPsKDK9aFdjOt8ztcD1HvRtkstOQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hCqdzqPh00mApDNLCrWGqTQuYONMVvotT+3lMEdUBPBp08/Xg0lNce1oN0gqK8+i2
	 nG/Yit8AOAca53Ieg1mbgBSuQ8EbPgTdkic2p4jgtTOwtibge00mTtiBlPLBgF6bMR
	 ah7+4xr9al+aMoxzL3YUOpIKj4qPIiw0hRINhd2vDjKU+tML3OcIiCJIspxbveb7Dz
	 824RlDVfMYIxSgLGvNO1NnjdqiX10ssLbeIVDytyMyBGB45oNBrraBIP7cQQyOIqGh
	 j+gUL3AK+KMPPV/XQaD8tBV9VxC3md5X4RxgXhnVIy3SOmH6HU5mIkDw3XEFH8vWn3
	 9XVA711e/WJNA==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c1479a959aso9249191e87.2
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 02:48:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFM3KJfbduARGi3MRak60KgG23cWFIC7a60dqA7ditJ1pKYT41Il8onWJiwND5uqrZeWDwLlae85x2+wA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9bUT5LpkYwJANN1gQEMwWcFh5jsJ3chzLNC86iCXz2jRpvZHe2
	aF5uTEwo8TU0dsNWcQrOc0kHYaTu3h/vCZB7hw0sbu01RfM5Vn9Fi2vsQa0tc3/UPfJYUGFsZKa
	Mk2cwCAitcr+Z3lvlSojVZ/7bJ0TU0v4=
X-Received: by 2002:a05:6512:1301:b0:5c1:4a64:ca27 with SMTP id
 2adb3069b0e04-5c1bc660898mr11280978e87.6.1796122134866; Tue, 01 Dec 2026
 02:48:54 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
In-Reply-To: <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 11:48:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
X-Gm-Features: Aa3M54rcSmZqabuHuGFZLRR1BF0_H6P94vq4Z-_Q9RMPWo2HQ1koem5DYN-ega4
Message-ID: <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:47=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
> On Tue, Nov 24, 2026 at 10:51=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.co=
m> wrote:
>
> > The DT pinctrl helper numbers the IRQ banks from PA, even when PA has
> > none. The A523 got a DT interrupt for its unimplemented PA bank to work
> > around that, the A733 would need the same, and on both PK is written
> > past the end of irq_array.
> >
> > Number the IRQ banks like the static drivers do, with irq_bank_map for
> > the A523 and A733, and drop the PA interrupt from the binding and the
> > A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
> > made-up interrupt.
>
> Patches 1+2 applied for pinctrl fixes.

Uh rather this goes for-next because it doesn't apply for fixes.
I guess depends on stuff merged for -next.

Yours,
Linus Walleij
