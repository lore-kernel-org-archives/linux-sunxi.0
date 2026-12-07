Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732915;
	b=X0qm2EG3GQhkVal9uw9zQy6qrT+Nu9c9kK14FvADVSbUNFRSNIVCFvc/6g3FqzK41k3S
	 CY14P6l/P/A5RmDFdlvnwf1FKilnGaeusJvdMnfWaWU7GWOOkFlWj2xph2sykSI4KgUzp
	 BDR5dfVPXVO4T/72axXayb5+0NptOYYKXtVJhxEC5mVWXVqiZ24JxJSUpxWJMR1uBdBn1
	 cDVeCH3lodp2g7uEu5cjRdWcsdgfIPbZdWrrgEzF80JcSJ0wV6pojCH5nkBn1XEOyMZR6
	 +UVhb+jIW11th4l7TIZDLpHyzejSXXPUK2uKu7MykWWX7xJmKoA81SB11sK7HBEOlhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732915;
	h=Received:DKIM-Signature:From:To:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=061LGvC7OE279fO8gYPluNPHqOQQJGh17RAFDDgB22Q=;
	b=pEqLAyrtN3p9ruhZV7FuRa8HXVnLkbUsBG2Q6nnKOT075jgth3H1ofkRHKzH7ycpTemO
	 cM9ahDxiEe57NZGUv1Zct3FSgIUOaNRiKx524K3jDLjvwYu66xQBUUDs2XAUhp1Pk/xMa
	 JV00RCsD4zHCR356lJ5+cFgFYLNCmQET1y+Br+alWDdt3MvzE1kgmIDNZgs+LmceK3el/
	 7FM47cmY54vXKRL3OVrg8WIMC68TrQZn3ghqj2Mx9mQLq05vSF+nUYFpLS9FUbP897m1f
	 IE0PcnMA+f2Yca0eKO9DGDanPLJ/GfREeRASsd5ztsDG+H9YLA0qvGnvxoYDy3fs30Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ve7z3acK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFE3606A31D;
	Tue,  8 Dec 2026 12:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ve7z3acK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A841B1F0092B;
	Tue,  8 Dec 2026 12:28:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732914;
	bh=061LGvC7OE279fO8gYPluNPHqOQQJGh17RAFDDgB22Q=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=Ve7z3acKxc19Ncfj2GhU/Qjp6qfE4o9dUonqUoykg5BDDr8B0IXVbsRLWKGHFMNtU
	 aN7NNXdT2By6+Fr3E9mkPCYi2JNFe037RBejQC6YXQ4rzYODtU9R22645XUCO0E+Cj
	 pnL+BAD2jrzBZFBHjaZDtuuPLBCDHk6GlhNLF7pcKgwK3JS8OBikkfRs/APa4POUbk
	 TCdx+rS0WakQVfBKzfRMSHRGq+0UmjES8RfMbBqC442obU5X+h4QI5p9S3ky4jbiAQ
	 5OL2ok8aN8+1KnQ0bmiT6w7I9gd6mQVzXFhQMrjEJfIFjDzZJeN+Lf0+2mRJJ5TU/c
	 nOrAHPy4xza5Q==
From: Mark Brown <broonie@kernel.org>
To: Ban Tao <fengzheng923@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
In-Reply-To: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
References: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
Subject: Re: [PATCH] dt-bindings: sound: sun50i-h6-dmic: Add Allwinner A733
 compatible
Message-Id: <179666840072.222727.7333253172695985061.b4-ty@b4>
Date: Mon, 07 Dec 2026 18:33:20 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1152; i=broonie@kernel.org;
 h=from:subject:message-id; bh=9ngMaYgyrNFodv1gPUdWEMyZq2DWnVGZRq/ay/cPXQg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFv79vybVlltULTptpy/xtf9HnHVNbjx3YsWtdsZun1
 8NGff6GjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzkGT8jw0fOzIA/qrPdbq94
 u32SdJioQtiqy5kB8Xrh6/R+NGZ6lzMyXJVnlntq/MFXvedC9Ytbj64uuCV5029b9FX2vN9bry3
 4wwIA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 02 Dec 2026 22:04:46 +0700, Nguyen Minh Tien wrote:
> dt-bindings: sound: sun50i-h6-dmic: Add Allwinner A733 compatible

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] dt-bindings: sound: sun50i-h6-dmic: Add Allwinner A733 compatible
      https://git.kernel.org/broonie/sound/c/afb974df932a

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

