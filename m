Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055980;
	b=HOCYY3zU1I1oCjEo9Ct4nmEsjJrC4RAxFuE8lwN/k8Q9NUza9JuCyUzGZoKKgsTqRsnx
	 5+bJu30RJC8CTi5uS6fQsAdOfZDRRH80l79gAcbP7ptnjeIZIyqqgWVbY16SMnl5OYigW
	 AGwDqyjt4JhUpwxwnGIjqItHHCS7mwRDguXkH0Ukr7EYvgPoEvbC76Tm12hAhw1PxXzPD
	 tL58K91bpTjDBs4LTgW6f3zBiISr4XKZQoG0obfV11QMNthomb6JI93AKrm0Pv1/Yuf74
	 CGxSD07C7hnVDZjlJfwDFcXD5IUpodqA7oycpVOTW9sDkSh4LnyXHGSlz6HQE0LzlBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055980;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nEyjzLaVwQdc0UnXptUUxCEypQTqVUAC58jidGR8RM4=;
	b=JAWNwefHZ6EgPFqZcGm11TxQt1SSaL/1gDAm4/oH3EqMfoqRUS39hHKTNRtRKxkvI606
	 LwFStbSrc8sOmqlaHjN+Xw+vw+HUYsaC2VyY+cCLJ8w+GNBzh0lMCunPSwRu03ALSpdsN
	 VnqZ766/lMdBkVRMVDi86BhPnIGkKxyYui9Jdu5S4wMGH3ou614l21Q0idSGuKor/yM3D
	 Sk9PQfyDtptQY333zaBpVhxbjo2jGp1Jt1TLTHHB032B3T4RImDp+dEbCzB+zcooirNpP
	 vXHNqVmcLhbYk1BerEBHJROsndnaISMXJd4r1PmqxC7qmuQAN7AB4JxShl2+/MJA4DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Muycqba2;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60FCE606A320;
	Mon, 30 Nov 2026 16:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60FCE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Muycqba2
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DDF5114BF;
	Mon, 30 Nov 2026 08:26:15 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 166423F7D8;
	Mon, 30 Nov 2026 08:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796055978; bh=NLRb1B4slCiMBDUylhq+nyaT8xD+a7zztKKlUmjtbXg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Muycqba24Sa7Xcr+0kZ+23BDEfd7bjS2Opfc8/lumvj1p0B5RbdCPjtjwu9OW95ZR
	 v3GfOjf/7Hvw1Oa56GRn7oAkPJ7jAUtCiEG1YJpCv2nvBevq45c4U+UX2oiUZxN26g
	 BzzmePAeVrX2vnvo9KnTXWGzQ8Wy0+8FnHO+r9DE=
Message-ID: <26ad8d62-502d-489b-ab97-8924035d4aff@arm.com>
Date: Mon, 30 Nov 2026 17:26:15 +0100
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
Subject: Re: [PATCH v8 0/5] regulator: Add X-Powers AXP318W PMIC support
To: Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Hans de Goede <hansg@kernel.org>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 mfd@lists.linux.dev, linux-sunxi@lists.linux.dev,
 Sashiko <sashiko-bot@kernel.org>, Conor Dooley <conor.dooley@microchip.com>
References: <20260910-axp318-regulator-v8-0-e906a61a7f3d@baylibre.com>
 <20261119191607.GC70182@joneslee-macbookpro.roam.internal>
 <d6f8650d-1713-4e54-aacb-b38fd57e004c@sirena.org.uk>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <d6f8650d-1713-4e54-aacb-b38fd57e004c@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Broonie, Lee,

On 11/19/26 20:27, Mark Brown wrote:
> On Thu, Nov 19, 2026 at 07:16:07PM +0000, Lee Jones wrote:
>>> This patch series adds support for the X-Powers AXP318W PMIC, which is
>>> used recently on new boards with Allwinner SoCs (the A733).
>>
>> Okay, this looks good enough.
>>
>> Mark, do you need a PR?
> 
> Please.

Is there anything we can help with to push this series forward?
This seems to be the sole remaining blocker for the basic Allwinner 
A733+first boards DT series, and we need the PMIC bindings ( + driver 
support) for that to merge.

Cheers,
Andre

