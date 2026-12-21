Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884240;
	b=5q/r8RorO1RHrzvXMp+1Y9M0z/FkQ9e2M397Drqa+4CVbc55xjLsVkSlUBM2imOugC0T
	 YpgepT8GqYzFo1067oAnpnDkOs/wJCjhgQYO5gOc6qWFAKMjQrTWC+jBJmnIPUbLzLAMR
	 kFBL1Vm+6wG2H7VVW5bm5eUv5ipx13kUJo+TBD0Fmb9emfKYTzgT1EE2uIgtdR/8WpZeq
	 58Y/8anWhoy7Kf2q1sQiinct7xe5heu9xKbHtCQcDwCSX3EoUvdZBmf8wgVIlWoxcmy/Y
	 zyR3LVssyb/IlhQSCEyWy5CEL5ug36u+LAkJrIW0TuzhglEKwHbaqCVwIglY4ZBYXkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884240;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=W3gmBnN2QjuJjuaG4Wv5shobRcplend13jAUkpCfEdg=;
	b=ToLA/1ASIrxyS9ao2xTrtETvT16tIDD/jN50mh3WVAi6e8v0SfMUhIqEB002gMMmCm7V
	 +tLaxrUDk5qC5gngU7i9L/siVLWyhl3w0h/IJr++0N/eQl6QMQOncCOLu3URKuBLZJWaj
	 kWs9eSlohFnsAc+lFODkH1gUsKpre97DqqduuUkk9rMQdBN5uUKtQnggSi9hMI34oOFMw
	 6vqU/3RvnW3tl46YnbvRUp6bfYSCUKfcwltQYOzyl2c/z5ZDvOt6j44zr1W78ACFBShBG
	 qp5zttF9ZZxvDCIoQxmtN8w3Qf7OcUT9S5ziuNiqF4GOUBFxp4RIXIHoDeS2PajMZyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kNc/9Tmu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5149606A31A;
	Mon, 21 Dec 2026 20:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNc/9Tmu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B6D11F000D9;
	Mon, 21 Dec 2026 20:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884239;
	bh=W3gmBnN2QjuJjuaG4Wv5shobRcplend13jAUkpCfEdg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kNc/9Tmu+H3/VhXOhCwUUkyFxPlJh/9c5ndA4caueY7zNPMtiSvVJBrnE8xg+Y/v7
	 UU3WSj+YTuTR/bhJv7YRHt9nfTJ/OlouXanfUTHN+VaCIqzZmuLNAmYNwUJmd9SvVI
	 ozISsOMVV0hxRAzRjL3UzxY5KwmrCSKMvlEL1v8W/yf6JVTIafIVR87dNJhokcEjxY
	 O+c8iUx3SvqEk9e2ot8KWSIoDgsTP4mooqfRMDGVxaWSrFl2sl/4QSsr9d5cekbEq2
	 SaIl9oVR3TJFeqjixr33WxH81dK1wF3Vt5oPrQSdNgSlZLVKmKebqmUQ+4Gew126ov
	 y5+5mi+cxnRAw==
Date: Mon, 21 Dec 2026 20:17:14 +0000
From: Conor Dooley <conor@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Paulo =?iso-8859-1?Q?Jos=E9?= Rolim Braga Filho <paulojjj@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>, linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
Message-ID: <20261221-unshaved-given-fc1dffa0be13@spud>
References: <20261220223254.3478569-1-alastair@d-silva.org>
 <20261220223254.3478569-2-alastair@d-silva.org>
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
	protocol="application/pgp-signature"; boundary="Rfd8MCzqggzUT+uI"
Content-Disposition: inline
In-Reply-To: <20261220223254.3478569-2-alastair@d-silva.org>

--Rfd8MCzqggzUT+uI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Rfd8MCzqggzUT+uI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymJSgAKCRB4tDGHoIJi
0vk7AQDaoCXlCUlned4KONPdJMUdHFGSdwJQdHpyT6Nb1Q6PUgD8Dx1j4wViHJwW
4NGZGT825NtXSxjjwY8GSgwRWphYZA8=
=zYw2
-----END PGP SIGNATURE-----

--Rfd8MCzqggzUT+uI--
