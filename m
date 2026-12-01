Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144444;
	b=ENacLm04ijd12Hz9tqaBgu7toVZI+ziu0l5SqAn0qsrgI60B680wWs9ZYMzdv9DZnB+R
	 itINZ4dU7d7zsJWUVMOtbywVKCXKWbmWl3lSTW4VpDr5gc7bsSyjW6vEApEdNJ9Ca+YRC
	 4zWMaHMEhLMk1Fk/qi0SiepXfDSuPRVYCoVj+06YXkZM5Lmh7D0g686tnVxdnYazss+DJ
	 1l7DBDcgwYjC1EwvoQ5ykgnd8wTxbeKqSt3Jld7kVKpKHD0//cKoVWoAJKsLzOJMFFRTm
	 DVVjEn+ycCyqt1wL+cYfOFw5PmpKhMCkBIvxSWm9Sz0/MiD+1ZzT2vx2TLNv3iDVWdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144444;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WoqzJK4pMNYKNomqcnf+HDFffCB3ggcTsMqARCjaAVs=;
	b=BBDlio9TI8liUIkOXok6totUjj7BxBnb24EzPF/tTS3Dh9aA0dCwGbTvcA1ozycq2Vq/
	 Fh39s54BdZerG5uf3WKkqxkW0/Gm0VaZ7MrUBysiU9ynDSbLDq2noz0zbQ61QIQdtCxfx
	 9K6aMpVM5xm5CvDgYJb/ofvfAzaRcpTWiLiYE1beQColJVgfF1CL2b8l5OkBoQbi6CEcT
	 HhDqdwWNYaGB3PZZbuIfldDxTQraGH4SbKmxe5jrbWP6KsGoCQ79d2eYZ+szL4HHaGpKz
	 aP5f9S0LVcKp9u1Cfc8pGnVjy/VjjucQpdXGJhrhtCVh3F6IUAVuSD94imDRJFgYgyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GHG4nEdF;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97ADF606A320
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 17:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97ADF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GHG4nEdF
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 278751575;
	Tue,  1 Dec 2026 09:00:40 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D1E403F86F;
	Tue,  1 Dec 2026 09:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144442; bh=udEoO0vz/RvsNWWe6AIjHYGeUYV4wWzgUpbCjIANSEQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GHG4nEdF15uBnWHS+MjpC8InNLj92SszG0EpOiK+j6SYo/OlgKMHCSIDGXaOKp94T
	 KjcoY/RMtaX2SWshJzlR6V92zMJ/4Qn5dotcZYO6uNSWwyb2YDHbI4mvsvhba46BJc
	 ccHv/PnhF/UdKfCSs/PE2AfiyUdX2/t4Wh9qX3C4=
Message-ID: <38206aa3-128a-4a96-b44c-88de8efaff93@arm.com>
Date: Tue, 1 Dec 2026 18:00:22 +0100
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
Subject: Re: [PATCH v6 5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org,
 Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>,
 Pablo Mazzini <pmazzini@gmail.com>,
 Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
 Alexander Sverdlin <alex@sverdlin.org>, Jun Yan <jerrysteve1101@gmail.com>,
 Lukas Schmid <lukas.schmid@netcube.li>,
 Cristian Filipescu <filipescu.cristian@gmail.com>,
 Norman Herms <dockseed@proton.me>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com>
 <20261126-a733-cubie-a7s-dt-v6-5@gmail.com>
 <1jik1ild9n.fsf@starbuckisacylon.baylibre.com>
 <4c9ea902-24fd-4065-82b7-41d6df43b082@arm.com>
 <20261127-a733-dt-v6-04-reply@gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261127-a733-dt-v6-04-reply@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Enzo,

On 11/27/26 19:07, Enzo Adriano wrote:
>> Ah, indeed, good catch.
> 
> Thanks. v7 uses <&reg_bldo1> for vcc-pk-supply, with a note in the
> patch.
> 
> On a different point: shall v7 rename osc32k-clk to clock-osc32k, as on
> the A7S and A7Z? The schema still accepts the old name (deprecated), and
> CHECK_DTBS is clean.
> 
> Also, is no-1-8-v on &mmc0 fine with you? It ties to Jernej's question
> on 2/5 [1] and your reply [2].

While you are at it, can you also adjust the LPDDR5 VDD2L voltage range, 
to match what we discussed on the A7S board?
So ELDO1 should range from 0.87V to 1.12V, to accommodate the possible 
LPDDR5 VDD2L range.

Many thanks!
Andre

> 
> [1] https://lore.kernel.org/r/p3YaXlLJTguQBGnWyMpb1w@gmail.com
> [2]
> https://lore.kernel.org/r/9ab5f851-1b56-49ed-bfdd-46abdbdda1c0@arm.com
> 
> Enzo

