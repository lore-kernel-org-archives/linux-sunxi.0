Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740603;
	b=ozT3UexGVwF5mreFNZBIixTU/x8teSN7oUhzkDDgQP8XtEVBwPkWysbWigfQXN01a9eS
	 UWoNTKH60JHDQ5Ro1dX28XT/lQ0kckJrykMTIRLJR7I73JQeoQqaeu5tyoMi2x/gwmWIZ
	 LcX/+42J5EBo8vRthdrZRbbYA/j0S4gAJn07mWIwinb1SOY9X34WVDONbwdzQAKfcxiT3
	 APQvlCD2PhI3AqSlGi70LfsoT87SeyHFGsx9vFNPAxr28qV+E50FWNzN7qWZY9ASdQrWf
	 AdtjDClTqFPVsL67XeKA0ZXpO3/xWThC5AD6vA8ND/FgeA4baLOzoa6gYUUNiyD7OTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740603;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=P05LIOl6uXCl336nzL0LNt6gSuwbFTuLv16DjQ8kq1Q=;
	b=f4gbRILHZ21ZB0e17MZ66TDQDWjwDNmbyltWOH2U1Zlodk/gYqvaIlokYTgDNuEFrn8/
	 83GicP1QuLfaIJ1QNv1VQ04Bv4ZJ0uqzj10Tr+gWlU4aCJ/YCCj+m4wHf1ua3uPSeQSKV
	 9Mjspk0U73YDKcsaLAKvjYwpcqgu78ZJynyeGnas/Ws6SATwJWElJfN3qbuZEXFu9frZh
	 Z7OsfhljytnWsfKZaW+3hLqxmSYBiCRN7zaUy+7NAUw8SEcvFuUNzcwRErndIDv3zwHXt
	 5vmgOxqym6CSdZD7d/OjKmtTUKJ0ap/Lmw5E4e0j5EVBRYijyDEoY1yUNUwh7UIE85w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rEJcJ5Yj;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C20B2606A32D;
	Tue,  8 Dec 2026 14:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C20B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rEJcJ5Yj
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4EF971476;
	Tue,  8 Dec 2026 06:36:39 -0800 (PST)
Received: from [192.168.178.23] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E04833F632;
	Tue,  8 Dec 2026 06:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796740602; bh=1IXGI+bhfepbUqcjf6aHGhCp5hpZgmwDQ9b6GeNmd3A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=rEJcJ5YjJXquvFQJUWmy7pMElIjrN4rS3lcyFxeJvlEqJhx6cqt8sgqpAgvHv/lo0
	 WXnVOdbio97hHILHbDR7FxHQsb55FZPq3fBuBywpX0g9q+rmtcCBZGRLIXg7rg1DqK
	 psXfO4JjOFXW5GjviH3gdBXV7C7MsulWKuJhGAcM=
Message-ID: <5467354b-4403-4b60-bb8d-024dda9a5ece@arm.com>
Date: Tue, 8 Dec 2026 15:36:37 +0100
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
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <3b034607-4710-466f-8d38-de4c9068cfd1@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 12/7/26 17:41, Mark Brown wrote:
> On Mon, Dec 07, 2026 at 05:20:23PM +0100, Andre Przywara wrote:
>> Hi Lee, broonie,
> 
>> On 11/27/26 11:37, Jerome Brunet wrote:
>>> This patch series adds support for the X-Powers AXP318W PMIC, which is
>>> used recently on new boards with Allwinner SoCs (the A733).
> 
>> Is there any chance you could take this series and put it in next?
>> If I understand correctly, you were fine with it, there was just a conflict,
>> which Jerome fixed by rebasing on -rc2?
> 
> It's a MFD series.

So you mean it's purely Lee's decision then?

Would it be fine if Chen-Yu takes just the binding patch from this 
series through the sunxi tree, so that he can merge the DTs already? Or 
would that create more headaches because that might collide at some point?

Cheers,
Andre
