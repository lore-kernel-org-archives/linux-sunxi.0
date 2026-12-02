Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224124;
	b=UbgMBt8wUsM9kmCBVRYgQTDiIOP2FZeg5ZiFIPjsteVV4ErnGHkKLXSbNLZ6MIIFDdCd
	 RpxYtm8XCB3ZovpbIASAqzEDfiX915BMpTcFQb2IseXieSbJCnhpdBShbdNA77e1Pa+8b
	 r8r+4Ib5aJs8E8otRAmgJzcnnsvtuyUVnpvClnnQ5XIG8SuKGMedIeVjvo/CXCqu/665g
	 VBC5WKgId0hkrxxGGiG4tyc9SstHx1bwRKm5xBvL5cP5bowky3Q5ShxGUAq/n1bVPqWMB
	 NvobMOjGf82qMVEgi49Jzc21RDi3VKNkTD9ybtCBU/MNiUG3Xy0nnbA3TfPWrTlHOYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224124;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=ap7y2wT3h0411qOALVicoSflj462aC3l2ittbBgwo2s=;
	b=attFstmF1KVOsCfNRUWTw2wOuBmm9A+A+OrNV2lmsbtWtdawzQ7tg+MaSX2R76aADxNN
	 QY2jLwb04BHrA5YQayIwb4VK9/iv9Wx+HqET9HOTwiEqDziW1/57T67LB/K3KyRwX5Z+g
	 D2iNbEmu6a9r2/NJecBlEkB4nB+muuUSAYEIdldSTIxHnXXZ6xoIJ7N/4a4/OIU+1TxJv
	 uLQ71RCEC0Ipu2JMnXHI0Vyg3rds0drnVQBVdW2CNLpDU3wszXwAPtnr1GRjrXVAL+EeP
	 96DXrW9zHRrJt/zGMsZKHv0wvJ0AZ54c6qYEZR7/myZRvvnoM1EWaQtoYwobMFJb1PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGxMdDRm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E62606A31A;
	Wed,  2 Dec 2026 15:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGxMdDRm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF6871F00924;
	Wed,  2 Dec 2026 15:08:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224124;
	bh=ap7y2wT3h0411qOALVicoSflj462aC3l2ittbBgwo2s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MGxMdDRmg5pR+f54orJUvjJXoPL7dsv9jzN+qrVgCgzhKrluoTMWZK1wHxjAABg0T
	 kMqUdDTBfP5US/vin4JUoF2tW25osWjQXDsLSxqX4K249yF4GC7kOo8v+PqOuorYVL
	 lDo1Z4WXX4loEnNz/4MgpaeicrDPw1EMyLnZY51cLhDGZfp9WaYwXrG5BuAKq6SIG8
	 euxDBV6c4Y52egbSbb8MV4n/jsqgaJeYqY2DhtFOL+8zuynNDXwRjn8iSvw+eJSZzS
	 OGWhWz6i6urbmhp/T3lGwTknFg+QVWnf3mtHiW535kQoNfW1XMj6sJpsPWQfK+VIYQ
	 H9vFzT8KCeHnQ==
Date: Wed, 2 Dec 2026 15:08:39 +0000
From: Mark Brown <broonie@kernel.org>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] dt-bindings: sound: sun4i-i2s: Add Allwinner A733
 compatible
Message-ID: <a691651b-3bb0-49f3-bc4b-5506b9104df9@sirena.org.uk>
References: <20261202150416.174091-1-tien.nguyenminh@embeddedlinux.blog>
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
	protocol="application/pgp-signature"; boundary="k+K44IxWwv68uwJV"
Content-Disposition: inline
In-Reply-To: <20261202150416.174091-1-tien.nguyenminh@embeddedlinux.blog>
X-Cookie: Everything you know is wrong!


--k+K44IxWwv68uwJV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 02, 2026 at 10:04:16PM +0700, Nguyen Minh Tien wrote:
> The A733 I2S controller shares the D1 register interface supported by
> the R329 variant. Add its compatible with the R329 fallback, retaining
> the existing clock, DMA and reset requirements.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--k+K44IxWwv68uwJV
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQNHYACgkQJNaLcl1U
h9A3igf9E4c7LdzF+wCyLT//FSmUUKZwUV7rl6Y2zXR/mOpbRjRygzd+A0aQPUXB
OBRucDA7cWgg/RXZwZgHvEhSEs//bAOUM1Yo/k12f8pPrzny71dkM0nT23SNWp0E
1OMj6duZAwEiVTdoxgvHHE//K21qD0duMp5BUJIJrh+OxFeFIPVZ1/kdVoblFJdy
ypUDM/6n5ZZgy9IcInB9Axv4z0CsjpDELGJF1yN1ccXKAiYoybZ/PHB+oVKEUfT0
cgitTf3QwdrZDaANjWOpRegA+PFACC+9h4b6olaHfksQjLLkEJPKa8JEmO1LaWXR
m8kc8p4A6BrNBPNjwx0I+tLCIRPtTA==
=Bp65
-----END PGP SIGNATURE-----

--k+K44IxWwv68uwJV--
