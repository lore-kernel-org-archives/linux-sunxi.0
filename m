Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746314;
	b=sZniZaanASY4NCPdaha51cpQVSO8dpV+yrgfeMByS14Rx1b0Xk4lzukMKN1m+xKj53St
	 2oIDGUx5VBtMsL47LzuL3/+wOIXT/ReQck1f7ORA3TjTI+xekw1Zu9vBUBXh07NTEqbba
	 Q+C/9zffoly7cF1flwdvmFjxHPx0IQMrWRCXAr/mwDQZuPjtF8dhLFrUA/4xekqp/+cPP
	 xkbfQRrZSlbBad2NyLzZaxd/3d4PORWjFreRJ1WXGO8ibo5Ja2468u9y2gy+/q57vIC1H
	 VG3aLj9HBdhOEug96D3kCTAYBdj7RPcmUYMC4vCjumEXJGxuK7YBJFJyewLelRA8fEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746314;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3AVshb/as4/Owci9KIAyrWIfC/LSuXklFBPvmnUf0Y4=;
	b=EzND7G5p265GPDavp2LyCqLsZI4NE74i3LXjIiZ9uFOydTI1083Mu9IsD/M91pBQJdPR
	 AC6qk2GB9M3IKTNDNz6op4VOM/dG3MR2HQpXTfqYCVj3dyfGSi1Ex1py5RpXrLBBvWHQ1
	 CuIwSp+hqy/eEGO5Q8JEAp9TXTz2IapIVOlslLyK+yWZRmzkgzKy7fjjfJcHDo3WLDHrx
	 r4A+dMTV2kAD6+77mEWazzzQTpzqppfy86wwlqJSkthZ/5LOc+DakkEYYuy6IZ9io31OZ
	 ER1THbelcY2Illm0y539TCuLQAp0rFlTIz6avDwgLSXOlZDEh6DFCfs1y2hVOrvN/uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oWRfPALu;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C323C606A330;
	Tue,  8 Dec 2026 16:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C323C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oWRfPALu
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3F9181476;
	Tue,  8 Dec 2026 08:11:49 -0800 (PST)
Received: from [192.168.178.23] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C92A13F86F;
	Tue,  8 Dec 2026 08:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796746312; bh=O93JQ0+gh5jY/8vfQFPP7IYsV1uWS1r+bpIMpToEH2I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=oWRfPALuT/YnhpHqY3Sb37RoU4B+EbdtMaDFYnExsPzzV5MyThiissztmHi0XGcKG
	 61/5DXLeEWluhfC2LQ1auDM6L7gPoU1NGTi4FUXzFN/FIlb365aAbQTVzuuLASiwIj
	 So1iCSee6GRtG+nV0lBTfgEEuKxMJKj6hXsJL7HY=
Message-ID: <fca7f532-4792-4f06-891a-89bf6d7745b3@arm.com>
Date: Tue, 8 Dec 2026 17:11:46 +0100
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 0/5] regulator: Add X-Powers AXP318W PMIC support
To: Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 mfd@lists.linux.dev, linux-sunxi@lists.linux.dev,
 Sashiko <sashiko-bot@kernel.org>, Conor Dooley <conor.dooley@microchip.com>,
 Jerome Brunet <jbrunet@baylibre.com>, Hans de Goede <hansg@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>
References: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>
 <b3bdec98-95ab-47cb-a42a-c9850c41be81@arm.com>
 <3b034607-4710-466f-8d38-de4c9068cfd1@sirena.org.uk>
 <5467354b-4403-4b60-bb8d-024dda9a5ece@arm.com>
 <2f6d2498-4b02-4d13-8d72-50af4db75f9f@sirena.org.uk>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <2f6d2498-4b02-4d13-8d72-50af4db75f9f@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 12/8/26 15:49, Mark Brown wrote:
> On Tue, Dec 08, 2026 at 03:36:37PM +0100, Andre Przywara wrote:
>> On 12/7/26 17:41, Mark Brown wrote:
> 
>>> It's a MFD series.
> 
>> So you mean it's purely Lee's decision then?
> 
> The first four out of five patches are MFD patches so we need him to do
> something with them.  Jerome only posted these on 27th November, just
> over a week ago, so we're well within the usual responsiveness levels
> for MFD here.

Fair enough, I was just worried that we miss the merge window with this 
and the DT patches, which would be a shame, because I think everything 
looks ready. Lee was already happy with v8, and was asking for a 
"rebased resend", so I was hoping this would go quicker.

>> Would it be fine if Chen-Yu takes just the binding patch from this series
>> through the sunxi tree, so that he can merge the DTs already? Or would that
>> create more headaches because that might collide at some point?
> 
> The binding patch is also a MFD patch so I'd expect if it's going to
> conflict with anything it'll be other changes in the MFD tree, and that
> does absolutely nothing to get the regulator patch applied since that
> has a build dependency on the MFD code changes.

Yes, I am well aware that this wouldn't help with the regulator code and 
thus the functionality of the platform in mainline, but keeping the DTs 
out of tree for now creates a lot of prerequisites for future patches 
(and there are already a lot, blame AI), which is getting somewhat 
painful. Extending this state for another whole cycle doesn't sound very 
tempting.

Cheers,
Andre
