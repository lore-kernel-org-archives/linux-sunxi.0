Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661685;
	b=uCoOKK/+h0Yq5fXFeyaXubcBksMjBi097Nm7edB59UtrxAlZ1xJi6VLpm5NY115U7DQ8
	 yOttf5a8u9S52DSSKRlUVVwYRf1XaUbgHiI6jOOzp/b5Y8HSnv3vtIbdx5YGgCs+ejybV
	 LpULIRY6L4/zr59oNcagtf0MnFX1ups1UI0oj/JGm2uigOTlrIj7TBHj93jcX+KtQyYy+
	 Aus8vbyTcbtN7ODIp8VzVoejhpbyQbJlC/1EdZULyC0lj22dlBTFHALTxkH/9ropXgquj
	 f0SLAeOLdFfqny2SRmHzEA4lqMtNPPxj1XRhcB4MqyULkdbQ30vlSdfUZu2nMw1SgUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661685;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=RG1lD61q/ONbLpbBa9DwPh8qLS9kIWJm+NNafkj/UP4=;
	b=tABMeZ3SE/PUZGpqXqC4VkKbUgf6LG7eZ60Qg2J6d/MA81xuZJQs51pxWcXjBtgr5ty0
	 np2Ypc0i2UFa2L9E14QoGKTuOFUxikbPKor7fc37t/FaDw8H4vrCuZE22r7PLCeDiBflq
	 4IjViuIsSRr7Lq8HOFEFFw791DPsbgFADtV7UdMLqp91t7PfhMO32flse2FJyHXREM1K7
	 H63LEwPQCiql+F0wGEFWYjwv288bq4LwufPHXNik6tUmUFZ/2JzHUpVRdVlMQBeLzCzhu
	 412+4GI+//fU7naG3owZtSnDjR/hRgYmozuPfaViTbrFmsUdPG3wblMYOCMlf4WOGHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXmDT8Q8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5675D606A31D;
	Mon,  7 Dec 2026 16:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXmDT8Q8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CB6C1F00A11;
	Mon,  7 Dec 2026 16:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661684;
	bh=RG1lD61q/ONbLpbBa9DwPh8qLS9kIWJm+NNafkj/UP4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AXmDT8Q8goUHMI+O5G3WquV2GBi+NOITVlibMvvBpnIDMQ8QyqXewxARNM1zYEykS
	 UbWoZ3pRvUm6uctfcaSF3htoGZZCvPt7ENUpoFtlzn3CjA8OlKBM8EGA9TVqX2cptZ
	 d7zStspSeBqSxoZhT7aXyN2tiD3XjdeSY4/ZOn4ol6lmPBcSV8YeRZI/wcPTeVgFQu
	 dKTqisXSRwqjZXl020qixo3FxK73Y9FAxJLOYyGlZiApeeeRJGqAAKV25T57XXELf3
	 GQ6suFaf1PP/wgfSAf0fMaWUfP6EDkAR20zcghqv/B8GmtJw4KPTSEgW17zAXHCwRe
	 ldDOk+TtTV3ng==
Date: Mon, 7 Dec 2026 16:41:19 +0000
From: Mark Brown <broonie@kernel.org>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
	linux-sunxi@lists.linux.dev, Sashiko <sashiko-bot@kernel.org>,
	Conor Dooley <conor.dooley@microchip.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Hans de Goede <hansg@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Subject: Re: [PATCH v9 0/5] regulator: Add X-Powers AXP318W PMIC support
Message-ID: <3b034607-4710-466f-8d38-de4c9068cfd1@sirena.org.uk>
References: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>
 <b3bdec98-95ab-47cb-a42a-c9850c41be81@arm.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="T29BdvynZcNi8NTM"
Content-Disposition: inline
In-Reply-To: <b3bdec98-95ab-47cb-a42a-c9850c41be81@arm.com>
X-Cookie: Mother Earth is not flat!


--T29BdvynZcNi8NTM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 07, 2026 at 05:20:23PM +0100, Andre Przywara wrote:
> Hi Lee, broonie,

> On 11/27/26 11:37, Jerome Brunet wrote:
> > This patch series adds support for the X-Powers AXP318W PMIC, which is
> > used recently on new boards with Allwinner SoCs (the A733).

> Is there any chance you could take this series and put it in next?
> If I understand correctly, you were fine with it, there was just a conflict,
> which Jerome fixed by rebasing on -rc2?

It's a MFD series.

--T29BdvynZcNi8NTM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsW4a4ACgkQJNaLcl1U
h9DZ6wf/YIih5GPZBJeUz+1LAXh3eI14PT3NT5cC4twUgdhK8DUPQmfSAPy2BJQI
Oi8Pjn2B2GuHg6rt/SbQElE79OMbEHVlUImngfaUcWI0q3plnoiO2sH46sNuo26O
K7NrOzasenI6YTt5nAJ0NEZ+MwYI859yiXoyi0FNizTADcpIlmXMWGF10zzo4ggi
7yoHNyds3Bijv7KczgBeWdY3+cmXnyx7BGZr7gecvL/Kj+IZ9YyJcDIbHyFzxd6R
vbwcqg6K1yEDNl02xY2C3yL7rsEUc6o50Rx5hh5lLq1jVs8fLU34da+T134/Fbxq
nImxDWUCIA64/9IX9vujcNZUUvPmwA==
=cqni
-----END PGP SIGNATURE-----

--T29BdvynZcNi8NTM--
