Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741387;
	b=A54RlKwXMLBWEhZBTxZ2VY4hVRc72scjOnL5b+rCZzvDF0fBfy8thQ4zpZnjsYP5BFvP
	 /++CcKvqF85yRvpKxpvQgvcgkDOD4JkPCDP1iENTIiEpZnFADdTZx8C+pcaD7Qb0ckogt
	 seQS309w7z2Czi6RkZjwAfGIAK5LODNJOd1Mz5tJYfHVY0MpvOLeH3LnIkS0MAVw8t3CP
	 FgeLON1X4evN0/rsqOGtsgZ5SMzKdskg4JidiOaHzgVTs34d9MikYUG470ddNbBdosukn
	 yXR8K21Me/cfgT3Ur4/KjbKXycbSRCQ7Hx+srURBGTp9kWIW43OUydT8v/HP0b8/xfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741387;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=h2JqOEh8XLo9nDngKvbE8/lBvOeOUtXHWRyyaSqMjTY=;
	b=e5yYhxUnC7qbDlVGaw0I6FsSRmiO/1fnf9ICXRlmvomxmDOoZCFr9j2gtJ4/xYJFcMez
	 aXy92Fi51Zg+kTjoD7f7179Wd5xC131Z/B2Co8iegIBqeYDJY6Lf2ckgjNzzPukcCL8O9
	 rehUqxn2+qB+a7k7l4fBXGw3/AF5p62kmlmi4a74AT/X0J2bcjpZ5vnr1dUoPwbciMiv4
	 0HhrCt01k1+TwnuF5iEZCEHUsaXIwVqknaWFS1gC3KOi6aYBgpR7Qd62MHgYRrHCQHXi+
	 k5mAzqx1L8ZBMs8iypjkOunO0BHcGGDt5YtyGSuQDTpR55e1glJ8ark+5eRyK4WbvYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a73xxPpf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EB6606A334;
	Tue,  8 Dec 2026 14:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a73xxPpf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF831F0092B;
	Tue,  8 Dec 2026 14:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741387;
	bh=h2JqOEh8XLo9nDngKvbE8/lBvOeOUtXHWRyyaSqMjTY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a73xxPpf7KSJuEQwvKoLayDsk2DsTvI452ZYXZGPOHQQE4GodDWcBIn3J6AYzn+N8
	 MudJFRl4iT6QTItslQICDtq6/9vv0mxY+mTybAB7cGKlAADhnTwMLyLX0s4v0rqBmI
	 OSmT5t0Y0Bmp131OmzvcN7DLIEtOH8IExwUDoU8fzk15z8K00bXoQd6j4Kn7y2tEJN
	 /zYK+FkTEkKcqGvNWFyFe0HPx9BEwuReyAmzrc68a4EBWc0UZKkqOYwizdkNSp9niz
	 5i1szd5vpMWyiwBb3hQYrqP9zLvwgTR1881XtPxv4Nq6DUcCppx1oUp5E2U2RwCibt
	 upJvW0+VsIiwQ==
Date: Tue, 8 Dec 2026 14:49:40 +0000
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
Message-ID: <2f6d2498-4b02-4d13-8d72-50af4db75f9f@sirena.org.uk>
References: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>
 <b3bdec98-95ab-47cb-a42a-c9850c41be81@arm.com>
 <3b034607-4710-466f-8d38-de4c9068cfd1@sirena.org.uk>
 <5467354b-4403-4b60-bb8d-024dda9a5ece@arm.com>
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
	protocol="application/pgp-signature"; boundary="KQl5gzAWOfuWPDAk"
Content-Disposition: inline
In-Reply-To: <5467354b-4403-4b60-bb8d-024dda9a5ece@arm.com>
X-Cookie: Vax Vobiscum


--KQl5gzAWOfuWPDAk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 08, 2026 at 03:36:37PM +0100, Andre Przywara wrote:
> On 12/7/26 17:41, Mark Brown wrote:

> > It's a MFD series.

> So you mean it's purely Lee's decision then?

The first four out of five patches are MFD patches so we need him to do
something with them.  Jerome only posted these on 27th November, just
over a week ago, so we're well within the usual responsiveness levels
for MFD here.

> Would it be fine if Chen-Yu takes just the binding patch from this series
> through the sunxi tree, so that he can merge the DTs already? Or would that
> create more headaches because that might collide at some point?

The binding patch is also a MFD patch so I'd expect if it's going to
conflict with anything it'll be other changes in the MFD tree, and that
does absolutely nothing to get the regulator patch applied since that
has a build dependency on the MFD code changes.

--KQl5gzAWOfuWPDAk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYGQQACgkQJNaLcl1U
h9A8lQf+OkzZa/z/oH9yT957DxYTb4Jq4/v93ZOLkp9acntriytSevR3pNO92ajp
HAuo0irl0KaeqNpygpnA6eAGure9UDpnslgkw2B07PGyvj+oHm8uq5JeIryYnOzS
DcRiKDzykuDQaq5atM2/BKZmNgGbg9WBNrilOIpjTy1tXVjoc5kaTWxb8x4Pan7h
MPl9Q3hQGWmdWVXETmOcHHnsOJd6aXkp4vr3cXohGawwOkpS7ojJlXlANWBLpL1s
cyKgbb9FYaYDnXzKs2Evmt306tT88Fg6ekvq8XAJH9CotjxSEdjSs8gMHGE5/ogV
xhBnsm/QJJt+L/nwd9LFOcgl97rqgg==
=pEVi
-----END PGP SIGNATURE-----

--KQl5gzAWOfuWPDAk--
