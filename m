Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123888;
	b=P5C1u0Yp6HfGT4JeYZf8d2IzMTpxPVQAQTQ9wu7z9AOkMEFRLAmoBdNUEGyc4FnFxEFN
	 m89Et35vTv36G+lgC+jwbNphIfHtaUaiVqcpDRKC+i3YWpK0qT77nvojekF3i95fVt8HL
	 7jssaAIUaWhmeOrSpbsxNRJ0n0eo3nUY6PweLu8Fd2B8LxzNvYmri1qKGpFJ4LAiMjShX
	 YN2xIWomRV+3NHL14HHhwRL15nD5aPYzdl2mJWDQ8QxOWSsRL147Ei3CPFYrMAyqglqcJ
	 IPjZ/j0X3N79AoOWnFGgzEhIQWr40eIOvTZboooqYpLDJR1x37+H/fJuNXxGEjOxi8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123888;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iqzXRQjw/Qj5Emx8iLVzNcD9gszdaVWHwL8fMf2yVMM=;
	b=oJj5vft20xqKWoFxpZ9TYCsK5bXUu/VQpdYRU2PiQWR4sl+qe+jxunWnNR+uUtE9jAYQ
	 SfHBM+/Bod0uathXzhWL+oU2RkZlGJAUglsdPzyKEs/F6u3l3gosbcZqSlvU5T5TZnEk2
	 wABgBQClQeZIn98Um5qvX8lGd87qfIe8nsbE1DBXJF4tOo0i1oWsaTKcEZKegWlKzjX3r
	 8ZILYKTDfDuDmZ4J+f2YlNrrZFhjVXy5bWKhluGquyFDODYKcXgwV3MuN62HqZQ24Jl8g
	 kI9fs/HeipHfwYxGYv8mti7t/xWY8zmBSoMmCMmICXktG+NQfHMl21OFwS7iLVB5A8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0Y43fFO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED29C606A31A;
	Tue,  1 Dec 2026 11:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0Y43fFO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE9B31F000C1;
	Tue,  1 Dec 2026 11:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123887;
	bh=iqzXRQjw/Qj5Emx8iLVzNcD9gszdaVWHwL8fMf2yVMM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d0Y43fFOI5DYs+LiCN0AZHnxGOFgVM8Qsb4SLAq2uadVGpGjEJh3jO4rvyBpn69/M
	 Kuu3kPdmgTHYr7AvJmDrVnMzH1vs/z4em894S0QCku8N1XIoQB4XTw2xaB/FUEzdap
	 sYmi1/8GXPAKAzttJrfZG4C1XSG15UL9deGzgaeBJHqsDp+nPL8e6Dmaac5MngrNwZ
	 90mOQn9wXJE+SDjD41tGWwADTD2HEI/1zHEPKIPc3Nh95D+8j1oLvCLaTZ061s8exW
	 /EYpXkhf3+d9TxyIVUxlRypAKPD4rGpr6eoWyJJrH+SKbmPHyJKu2k+IXZLOQBQrMJ
	 qWPl9sqyay8nQ==
Date: Tue, 1 Dec 2026 11:18:01 +0000
From: Lee Jones <lee@kernel.org>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Mark Brown <broonie@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Hans de Goede <hansg@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
	linux-sunxi@lists.linux.dev, Sashiko <sashiko-bot@kernel.org>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v8 0/5] regulator: Add X-Powers AXP318W PMIC support
Message-ID: <20261201111801.GM90630@joneslee-mac.roam.internal>
References: <20260910-axp318-regulator-v8-0-e906a61a7f3d@baylibre.com>
 <20261119191607.GC70182@joneslee-macbookpro.roam.internal>
 <d6f8650d-1713-4e54-aacb-b38fd57e004c@sirena.org.uk>
 <26ad8d62-502d-489b-ab97-8924035d4aff@arm.com>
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
In-Reply-To: <26ad8d62-502d-489b-ab97-8924035d4aff@arm.com>

On Mon, 30 Nov 2026, Andre Przywara wrote:

> Hi Broonie, Lee,
> 
> On 11/19/26 20:27, Mark Brown wrote:
> > On Thu, Nov 19, 2026 at 07:16:07PM +0000, Lee Jones wrote:
> > > > This patch series adds support for the X-Powers AXP318W PMIC, which is
> > > > used recently on new boards with Allwinner SoCs (the A733).
> > > 
> > > Okay, this looks good enough.
> > > 
> > > Mark, do you need a PR?
> > 
> > Please.
> 
> Is there anything we can help with to push this series forward?
> This seems to be the sole remaining blocker for the basic Allwinner
> A733+first boards DT series, and we need the PMIC bindings ( + driver
> support) for that to merge.

Did you read my reply from this set from 3 days ago?

-- 
Lee Jones
