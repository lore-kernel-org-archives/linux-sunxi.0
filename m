Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732910;
	b=5r74y26mJohbiz50q30lIUSdUh3U5Yv/ZVMy7y7SqwMegYSKpWS/SN/oMiD9PifZIFwv
	 l8XjBtDj3F5HUy28S2xwdZ2kJWtnvRUevnPWResmjPk5TIE4evrBXFdbleXxxSUBbP38Q
	 T5GeLF64HYtwtcOR+zbPvUhs3jvwOgsyB7BKoL0cIjL6P6qOSvjr0YGLcRyDZNXvCVgmA
	 pBmgmZoKW1DUAoxasmBmG+St2yuLJunJzA9UPwT4HkZGVnmT1f6ek0r0lSw9OVWrcuHFW
	 gLxSPi3QtVEM+IseaZyD5L2AfGLq01IWy9HyD3esv12SiF55hyHSpF2NI1JOmnNvD+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732910;
	h=Received:DKIM-Signature:From:To:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4/LkYTgFiAjS6g+AflF91u9PxJ2n3ULjtZgz7HHcofE=;
	b=oAOeIipO1ys8a/oJGfFyRUEKvXp2lfZrCM9LUQOw1u8OiZgXK9TEERaVNMQCj8rFJpou
	 Zj8mVkbnHot7tQ378Qd6pMxWP5TJIXTAB97cqUqlgUm+1bgyQ7qn4laZBkJ3wr+z65EHd
	 nPS+sVpIUCvB+WAgwkR3T/hdWm4SEXL8QoYSYYOC+/wmoZdSbdYbS8TCrLGo1kAj0lfMW
	 30hkHxbAnhc6j0m8TpeBoVY+3PzK8dFfYWm4XQHvnTHahM9oJf9r5cJeOUzMx7BmwAuZL
	 +OUmu+iKM2AaLC/8QVrM6ZfeO6xg9UsK9E0jW1RQSYuVYVP48aJTNetFRfFas2L9yKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1ZzpYtc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE8F606A33C;
	Tue,  8 Dec 2026 12:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1ZzpYtc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1AD41F00936;
	Tue,  8 Dec 2026 12:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732910;
	bh=4/LkYTgFiAjS6g+AflF91u9PxJ2n3ULjtZgz7HHcofE=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=C1ZzpYtcOGtoTGGgHsZ5F4wN7ftxi8ea7QVsDPUTLPFp4ve4GbvVvXh57sTaZnpQJ
	 7Ch1FY+iF6cnf1d+ZReb/Q9BlrJlePhM3TSZpvf4hGor/UAzRg7R2+Agkn/7D1N7jX
	 SG7qeP0SGJHxMck4w7aWGONtWv+/HAGAP9N6qBw3DMPaxvXfUw5TCo0lngTNw6UWxU
	 885r0Et3KSrtdsUiJTUMv90b8Yzenn8TDD9XcnTGL1eVtnl9/Pnx6MEbSeJUCQc2I5
	 E1qIB0ZioRdTofWwoD4hMk2xwnudiSco/Yd4TQ3eECLWtoc3cVFvAi6Io8lKBGANEx
	 JLclpJTjJdYzg==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
In-Reply-To: <20261202150416.174091-1-tien.nguyenminh@embeddedlinux.blog>
References: <20261202150416.174091-1-tien.nguyenminh@embeddedlinux.blog>
Subject: Re: [PATCH] dt-bindings: sound: sun4i-i2s: Add Allwinner A733
 compatible
Message-Id: <179666812886.222727.10728966319858512138.b4-ty@b4>
Date: Mon, 07 Dec 2026 18:28:48 +0000
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1142; i=broonie@kernel.org;
 h=from:subject:message-id; bh=stYUWJAfx1dhDp7bfInKn0j2aZJmGWq12959tXffo3g=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFv7800Fh1ZcmNmYdvNb/33ZNetL/8UI9DQ/nNSztXz
 TbZ7sjP0VHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJWCQyMrzaUivNx8cVwSpQ
 +Zgv7YjjhA1SE+RWWkUKFUfxnX8XUsnwV6b385cGg892fbJLc00jb0zau7k2b5GVZseea94fFh9
 z4QYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 02 Dec 2026 22:04:16 +0700, Nguyen Minh Tien wrote:
> dt-bindings: sound: sun4i-i2s: Add Allwinner A733 compatible

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] dt-bindings: sound: sun4i-i2s: Add Allwinner A733 compatible
      https://git.kernel.org/broonie/sound/c/75e4f38f2c96

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

