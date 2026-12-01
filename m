Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144609;
	b=Ad/tAfehxxBewzE3VxZeaiz4NrRMsyv3PBjINjpwyO1uFGDrLcB3MGkxBQFTEztu3OH5
	 w/qfQTpagwWXeA8oP6h90q0TSyxPo3ivTPUvat9Kpf7FcNUjIq/yk05p05v+y5TnU5JOc
	 vElSa3Y34bg685D24LupCVrseSVZ7AjhfBc2lgIjyIKIJTNIg4NeTCmnZlXVHgdlf15ZM
	 gO9lc2LAOmnLETslX2vtGEyOngs7G3U8ZbSuxFptD6eHhF8+e2AiLB3LYKGLUqWsDp+al
	 h5T41p3HNbjXf/8gJ2u99IgrPZHCho9oNzM3NqWIzTmeLsOeUFIlq86k20qwBYdECzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144609;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2wT3UFAbN5GdwO+y2oEuV29mIf5yYpoy8mpFh5Ottm4=;
	b=mIjN+15/LOsgg9eQt72ILuAPECXnpnZtiGXqqluoJtSfqi4YxBuOVWOC4dY+RP10fu2O
	 6TOWgYRDg9AQ0cWWD5PSXmwHamaUy8VfKDWwzA7V1SU+cMFGGsvxTIAAuWD+JlghDwVVe
	 JHm5XG5X9WlSDdhDpmUA7yi4P6tEPVvBnagWJdlpyZzRZ/bqhxvRVQplaKR9qP6cQCRfZ
	 amikLtevFP1+dSqpCrmSugqezAHcPhXvuF6DEF9YXpYqhcSzbKp8G9ptc4KfZDbGK32tD
	 asQ6XByaZdvIvRIEUy9g09A5iq9MvlgqilLf/UeJaOUn4FYvAMpVERtZpXm8bA1Cy0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cThiVvTL;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F52C606A327;
	Tue,  1 Dec 2026 17:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F52C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cThiVvTL
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EFFE81516;
	Tue,  1 Dec 2026 09:03:25 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 18BA83F7D8;
	Tue,  1 Dec 2026 09:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144608; bh=YWlA2ly9I7sUpdKyIHr0BRIXNgSRGyCYP+PTIwUGZCk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=cThiVvTLsCRGZ0v7RFzFOUkOR27JS6ZxwgXh5ZTKVTPlq9QqjinSAvfmaeuJauqr3
	 v3QbAqxscDZhtBAbbVIUIKbWyK/oyVw4O1ma8suDkMZb6P6e5SwsI2Ou0cIcYxTgL6
	 /mhL6LfsQunbrYvGIRQsPSEIoeXmzUSEbjdMX5Yg=
Message-ID: <0052bbfe-4b40-4f61-a359-bc05228c1b7f@arm.com>
Date: Tue, 1 Dec 2026 18:03:24 +0100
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
To: Lee Jones <lee@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Hans de Goede <hansg@kernel.org>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 mfd@lists.linux.dev, linux-sunxi@lists.linux.dev,
 Sashiko <sashiko-bot@kernel.org>, Conor Dooley <conor.dooley@microchip.com>
References: <20260910-axp318-regulator-v8-0-e906a61a7f3d@baylibre.com>
 <20261119191607.GC70182@joneslee-macbookpro.roam.internal>
 <d6f8650d-1713-4e54-aacb-b38fd57e004c@sirena.org.uk>
 <26ad8d62-502d-489b-ab97-8924035d4aff@arm.com>
 <20261201111801.GM90630@joneslee-mac.roam.internal>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261201111801.GM90630@joneslee-mac.roam.internal>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Lee,

On 12/1/26 12:18, Lee Jones wrote:
> On Mon, 30 Nov 2026, Andre Przywara wrote:
> 
>> Hi Broonie, Lee,
>>
>> On 11/19/26 20:27, Mark Brown wrote:
>>> On Thu, Nov 19, 2026 at 07:16:07PM +0000, Lee Jones wrote:
>>>>> This patch series adds support for the X-Powers AXP318W PMIC, which is
>>>>> used recently on new boards with Allwinner SoCs (the A733).
>>>>
>>>> Okay, this looks good enough.
>>>>
>>>> Mark, do you need a PR?
>>>
>>> Please.
>>
>> Is there anything we can help with to push this series forward?
>> This seems to be the sole remaining blocker for the basic Allwinner
>> A733+first boards DT series, and we need the PMIC bindings ( + driver
>> support) for that to merge.
> 
> Did you read my reply from this set from 3 days ago?

Ah, no, sorry, I missed that in that flood of AI generated patches that 
hit my inbox lately.
It's all good then, hope that v9 looks good for you now.

Apologies for the noise!

Cheers,
Andre

