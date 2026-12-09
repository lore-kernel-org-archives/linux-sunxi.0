Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805197;
	b=pCi5i4iXCITQRo2PphLKwgnR/DnwE+f7XHDLndeUtWQ/9uiVxhhgOFRY7xza3rUCkJZ4
	 ff0tGrrAwgqUe1xV9dT6I7KwAfRPYo3yfLLXuzuXDWKUXZhHHItO8ENPd+023CdSOmky2
	 BUaDAz/hrg4ZoL2xY5JBEKlVf/XhkWkoxjx79wpR35tKYASqrxW8DfVzepanxYH6VjTrg
	 PaFpnxF01iNlN7FXzkSbM74b24I89k7VFypJkLsEC60B7nNNIx9YdiJNy682Qi2BxkF0B
	 LnNhx/JelEK/Oq6RV7lj96N0GvrYoVyb+hwugXyLO6OAlxpubZg/g25dzYNvp4n3LZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805197;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FC77qdhPPw874MRHckM87XHvy0wGOKQjALRTT4Yndow=;
	b=3osGoju3k+yW5HukoIEAbpV3ynDVj+8U0SSefD0G+WtQy/oRsjpk7HTSXZXxe3ZbMGGp
	 SafLmcG2+yMC085D1oSjlGGiL2tnL0braglWigDQMVF7pgXj9231YjKlKSLAssqlsSzq+
	 UKYJ5m1CeMeLjpyqUvvOQFvNnKfwsDs1RciqfiTV5IVdySGvymMh85cGaP2kF2nSXEmyd
	 IbOJgL7SLC3FzZLRSdp5fOHLVSq2/PBZOR+0aY17jKmoHEKwKp+cQAugJuKO+Zo3CFCGT
	 V0mveeGD1mFjx5knHF5eMNzyKIY/MKx7k1TgW9Xq21/u0L08Mishv/AfkeIQkqHrVsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/59Hp0Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4984A606A32F;
	Wed,  9 Dec 2026 08:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/59Hp0Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7BD71F0092B;
	Wed,  9 Dec 2026 08:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805196;
	bh=FC77qdhPPw874MRHckM87XHvy0wGOKQjALRTT4Yndow=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d/59Hp0Zt+OJXKEvbFzvQ9J0f/rww2zBogRRunzb+pCbmDQjWIsXCfsh0amgU44K7
	 6hv1vsE4iHQ7oCD3uR+eMXG/RJsq7O7nGyrx5/B82ApofjIGH6gRYxb3iZK1lagWR7
	 7IXkbf1i6+7Pb280X2pOdjiCbDdO1upg5qdLAUGUklUXxFRby59bQ62Yg2Z+bcGoTf
	 TK8PUlASNQiIGxIt3ZmeU2XPbie7XxWxLsuUjTGbLXm7fRMUyFpJ8gWeBmxHQD64gp
	 J5i93exninYdnYz1PBeGZZdq2zCH5XjO6CirgeFiPUc8+IRlyrRxFgOexyfxJrFySZ
	 ZT5N89NcShMTA==
Date: Wed, 9 Dec 2026 08:33:10 +0000
From: Lee Jones <lee@kernel.org>
To: Jerome Brunet <jbrunet@baylibre.com>, broonie@kernel.org
Cc: Andre Przywara <andre.przywara@arm.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Hans de Goede <hansg@kernel.org>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev, linux-sunxi@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [GIT PULL] Immutable branch between MFD and Regulator due for the
 v7.5 merge window
Message-ID: <20261209083310.GG12361@kernel.org>
References: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>

Mark,

The set without the Regulator patch which does not apply to v7.4-rc1.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd.git ib-mfd-regulator-v7.5

for you to fetch changes up to d339479e1aa758dd50f1a66f601ee144f6dc1d23:

  mfd: axp20x: Add support for AXP318W PMIC (2026-12-08 18:53:26 +0000)

----------------------------------------------------------------
Immutable branch between MFD and Regulator due for the v7.5 merge window
-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEdrbJNaO+IJqU8IdIUa+KL4f8d2EFAmsZEbwACgkQUa+KL4f8
d2GfOA/9ES23QTL7BM0Fv5HC1RXYEewj+Tfsc0dE/z1kMz5COXenqB/yc5RSrQ31
GO8TQreu1rvu9oSX/isCPxEd7GthnXWaJcA1N/RgvrqOWa8/q9njZ0cIQsqEKXLm
TZmx2WVP0J8LL79GhuNkkUp690dmA1mhaogekMTT4fTuMRPuB5+nJ04Fn1p+uQkM
J3uw5hENLPNGP3TyWiyjyv/fDbFSsI+cnidfkcGpYfkaCua7NFdpXyjiMM/FQeMi
X+gHDRbydBUvL88a/e/FKNeEvOtfMyjQl0ilO7zLBYqXncycfir1UkMrO4ars32r
khsAjJZePzEEFP7OAchXbrA+DxKacop6dasjNB1PBomw36uukfZ/Ae/fvWOpf2zK
ghGRB6jQl5bakkH7pgLlGaFKIeNPZTIWCuFW/mPx37TAosgvcBT2NsJI6JMPsCVz
wn3gHcp0Q4Bdjslsh7y+6MAlgiQlP8XR1kMW1RaeTWPBRueYWEvFhEY+ckdzNIuT
uLQppSaaoNFLJdcdtt/PXjLu1zpcgnzZDLrXjhKX5pesGjvXhhuwLxEgeXF/tYay
UUy+QRh2SsxIaD8lQz7Lcrm/4/phX7JkzmAxTko7ITK5/YFd37y7lcb8YzJjls9E
057Zfh320MnbYd3j5R9h87g+6F/JRe1DUkVVtbdWtoRamghPw70=
=PRdl
-----END PGP SIGNATURE-----

----------------------------------------------------------------
Andre Przywara (2):
      dt-bindings: mfd: x-powers,axp152: Document AXP318W
      mfd: axp20x: Add support for AXP318W PMIC

Jerome Brunet (2):
      mfd: axp20x: Constify axp313 and axp717 cells
      mfd: axp20x-i2c: Fix i2c instantiation

 .../devicetree/bindings/mfd/x-powers,axp152.yaml   |  29 +++-
 drivers/mfd/axp20x-i2c.c                           |  26 ++--
 drivers/mfd/axp20x-rsb.c                           |   1 +
 drivers/mfd/axp20x.c                               |  93 ++++++++++++-
 include/linux/mfd/axp20x.h                         | 148 ++++++++++++++++++++-
 5 files changed, 280 insertions(+), 17 deletions(-)


-- 
Lee Jones
