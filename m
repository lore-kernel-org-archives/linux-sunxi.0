Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660428;
	b=Pthsv1MaQlSpYjmkZfpSsw9Wi91IQ1VF8sNO7gwC8nFgxTrkQnMORCc2e3lxmYy46RK5
	 PSt+3EFaqeUo/c63lKE653rcnbHx2j0YvUMVCTijkMRU3NOIukaJdwVbv+NfmqPKAWLWX
	 tmys3tieXuzPG7uAiOBBRZ3hN4tXn3kuYfoSiRWGqYXMITezNVTpL3YL4KT9lXxQBMmiW
	 3sYADfi9Z5fBpK/WkWe2RGUPt48xHPGr+8lsSZG88brqkU6CmhU5FLuBRTnQ0orjhjTEN
	 HWfX7+o9NZzql3GPZxwm8UvjcNFVazyomDMfi9SF9zWrksYydbWwE4G/mD2p1Ee2LXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660428;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vzOVM7UxdH//9dIs5jxl2hqvrgPwmo3A6Go1BvHzYWo=;
	b=1YA8QOarEMrJC72NjJur+sbrU3P49cJAyPLq7FBn4N8DPJsSvProc1ZWZaba/T5bb3HX
	 dHCodqhRkFBtIe3A147LAMAcgDcymVFV44qAlYS4gcfu2BhD3elCB/dbsBQzWc+BJxSw7
	 SYcpHnb8Qkayh6qeSXhZzuPuT88s+1fXh3fimwQZvZIzJQBd21uZx/SW42yT65LChyUs1
	 zGICk6oDFyT8D80kmRKyNuzMS66AN2hEGyieVbT5jPjVFNp1NKST+e3gdMWgt0vtsyrti
	 Nq2uQoJ8FqPHE8O4VbJJG78pjCvD5WkUO3tv3Njd++PMEpjA1Yti58ItUVPH5GEH7LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Y4S39RMX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D9D9606A31F;
	Mon,  7 Dec 2026 16:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D9D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Y4S39RMX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B152D1476;
	Mon,  7 Dec 2026 08:20:24 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D55613F632;
	Mon,  7 Dec 2026 08:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796660427; bh=aZRqaWAN4+hklFGSM5AIpvKMPRoAoZ+jTNrm4nq27bo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Y4S39RMXALOCGIq/AcdGQNSe4sYjURvwTjqXZE6WXVxLpGTt2DLOS+OisMRM185KR
	 iFVO44foW/OWWmzrzL3/hhtzfl0+a1/Aggchg60iRLMQjFXptGB/17RL2jxl37frje
	 3pVIW5Hinaxj2ou3YPqmRFbPTR58GNaPfFM9rwhc=
Message-ID: <b3bdec98-95ab-47cb-a42a-c9850c41be81@arm.com>
Date: Mon, 7 Dec 2026 17:20:23 +0100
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
To: Lee Jones <lee@kernel.org>, Mark Brown <broonie@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 mfd@lists.linux.dev, linux-sunxi@lists.linux.dev,
 Sashiko <sashiko-bot@kernel.org>, Conor Dooley <conor.dooley@microchip.com>,
 Jerome Brunet <jbrunet@baylibre.com>, Hans de Goede <hansg@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>
References: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Lee, broonie,

On 11/27/26 11:37, Jerome Brunet wrote:
> This patch series adds support for the X-Powers AXP318W PMIC, which is
> used recently on new boards with Allwinner SoCs (the A733).

Is there any chance you could take this series and put it in next?
If I understand correctly, you were fine with it, there was just a 
conflict, which Jerome fixed by rebasing on -rc2?

There is a whole new SoC DT series (for the Allwinner A733) that depends 
on the binding patch in here, so it would be awesome if we could get 
this in, to move forward on this.

Cheers,
Andre.

> The PMIC features 9 DCDC buck converters and 28 LDOs, plus the usual ADC,
> interrupts, and power key components.
> A datasheet can be found linked in this Wiki table:
> https://linux-sunxi.org/AXP_PMICs
> 
> There was an unclosed topic regarding the handling of LDOs output
> voltage being limited to input voltage being provided by the supply.
> Chen-Yu noted the min_dropout_uV would be a good fit for that but
> the actual minimal dropout value was unknown. I've arbitrarily picked
> 1uV because it is the minimum the framework supports. Realistically a low
> dropout regulator is bound to have some dropout. This choice does the
> trick for now and is certain be less restrictive than what it is in
> reality.
> 
> If anyone has problems because the dropout is actually higher
> * it is arguably an HW design error
> * it is a good time to let us know what the actual dropout is
> 
> Changes in v9:
> - Resend rebased on v7.4-rc2
> - Link to v8: https://patch.msgid.link/20260910-axp318-regulator-v8-0-e906a61a7f3d@baylibre.com
> 
> Changes in v8:
> - Fix interrupt optional in the binding (mis-understanding on my end)
>    Resent quickly to avoid wasting time on v7 over this
> - Link to v7: https://patch.msgid.link/20260910-axp318-regulator-v7-0-de720ceb9bac@baylibre.com
> 
> Changes in v7:
> - Rebased on v7.3-rc1.
> - Applied Chen-Yu change requests.
>    - More complete register definition all in the MFD change.
>    - Add writeable region holes.
>    - Fix invertion between short and long press IRQ.
>    - Drop confusing comment about DVM.
>    - Use MFD_CELL_NAME() for the regulator device.
> - Link to v6: https://patch.msgid.link/20260812-axp318-regulator-v6-0-d6b84b55c000@baylibre.com
> 
> Changes in v6:
> - Apply wording suggestions from Chen-Yu
> - Link to v5: https://patch.msgid.link/20260720-axp318-regulator-v5-0-a1afa7ee24f9@baylibre.com
> 
> Changes in v5:
> - Fix shutdown register offset
> - Re-order patches to put fixes first
> - Tighten DT regexp around swout
> - Other points raised by Sashiko on v4 are unrelated to the addition
>    of the AXP318 support and pre-exist the series. They are not
>    addressed ATM.
> - Link to v4: https://patch.msgid.link/20260717-axp318-regulator-v4-0-50aff97084dd@baylibre.com
> 
> Changes in v4:
> - Capitalize patch 3 title
> - regulator: add support for workmode and poly-phase.
> - i2c: fix probe through i2c sysfs
> - Link to v3: https://patch.msgid.link/20260717-axp318-regulator-v3-0-779dc1b97dd4@baylibre.com
> 
> Changes in v3:
> - Correct mess up v2 errors regarding ops and ids.
> - Correctly propagate errors when checking axp318 threshold.
> - Fix DT binding regex regarding dcdc max ids
> - Add missing RTCLDO.
> - Remove axp318 PEK MFD cell:
>    As pointed out by sashiko, the driver name did not match anything in the
>    pek driver. While the device does support some handling of the power
>    button, it does not seem to match the existing driver. Register 0x36
>    relates to DLDO3, not the power key, as expected by the misc driver.
>    Leave this out for now.
> - Constify axp313 and axp717 mfd_cells array for consistency.
> - Link to v2: https://patch.msgid.link/20260710-axp318-regulator-v2-0-ee5f1c56b49f@baylibre.com
> 
> Changes in v2:
> - Dropped _NUM_VOLTAGES macros
> - Use min_dropout_uV to limit LDO voltage to supplies
> - Add bypass mode for EDLO4/5
> - Prevent crossing 1.54V threshold for DCDC6/7/8/9
> - Link to v1: https://lore.kernel.org/r/20251021112013.2710903-1-andre.przywara@arm.com
> 
> ---
> Andre Przywara (3):
>        dt-bindings: mfd: x-powers,axp152: Document AXP318W
>        mfd: axp20x: Add support for AXP318W PMIC
>        regulator: axp20x: add support for the AXP318W
> 
> Jerome Brunet (2):
>        mfd: axp20x: Constify axp313 and axp717 cells
>        mfd: axp20x-i2c: Fix i2c instantiation
> 
>   .../devicetree/bindings/mfd/x-powers,axp152.yaml   |  29 +-
>   drivers/mfd/axp20x-i2c.c                           |  26 +-
>   drivers/mfd/axp20x-rsb.c                           |   1 +
>   drivers/mfd/axp20x.c                               |  93 +++++-
>   drivers/regulator/axp20x-regulator.c               | 319 ++++++++++++++++++++-
>   include/linux/mfd/axp20x.h                         | 148 +++++++++-
>   6 files changed, 590 insertions(+), 26 deletions(-)
> ---
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
> change-id: 20260710-axp318-regulator-43545ce3261f
> 
> Best regards,
> --
> Jerome

