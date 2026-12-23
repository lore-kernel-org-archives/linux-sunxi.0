Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025456;
	b=2NjMC+rpmAWcrC88pAPiFpsq+0StXzRHz4nk3Nu9SmyuP4EMHe+JLXP9rcV7wh55hfld
	 Ov9SlKbC3POuHnaKfldIcq4YyCCIVfvCuvm1IcgtumVYCKO+hkIXnj37MJbegV8+xpURY
	 kCwn8SG3O1IV5D7t4Q/fyQWs5dWkl+4xm/VDImO2MYvq4q4NXiSstZEfmQ1i+976u3FbX
	 yw8PnUIPXqvXRGAq2OVBgjrXAZedi3duTLYf3cQH9UjExGMAL2WoFwYRKTVtB9z/dxzIQ
	 oKV4RtB8ohe+g8Nt6fBJ+q2/dyHZxLSsBXAie60/rWWzKM21wPu6d/ngwGez8rRefGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025456;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eqRM+C9a4gTt3x9BmquQ7Q9kNBCcoGko0SR26ajyZZc=;
	b=Zm7orSKAWOdT3bUxAZTUDczqb041rzHPrnFDmZ4RIFA7nmaV/X7RjriIRJr7MVcPebMi
	 VBoKogGclY5G/m78DVQd3UZNkaVQcMddbeN0d5Z+ZWf2zp6owt8jx2DM+Qd3Kblz5DwX9
	 Br+RhLNTWlGFlWUSbk8xN0MbfY/ceLtC5XcPePxt6dlw/7hyk9i2RwOsKVpq2lj4qHsgK
	 +g/zgBns1i/wsmBB90xF27krohgmhyUZfgcZ3G4yjcpTzaVbUHznPmANaodhGvrr0Ebiw
	 +2yfLjH2ok+mzWBckbg95IaWLl9g918YPDU/6lekZhaM3vfnu7/Ymt7HZiR9/nO2TqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ia2pZTFX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93ED1606A31A
	for <linux-sunxi@lists.linux.dev>; Wed, 23 Dec 2026 11:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93ED1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ia2pZTFX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 63DEF152B;
	Wed, 23 Dec 2026 03:30:51 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 760623F85F;
	Wed, 23 Dec 2026 03:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798025454; bh=D0JwFNAN1J4VqBvVYkvBSZH43giTR0S9DZH6zp/xhcU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=ia2pZTFXic4ASsV87R3x7SvEjKJ1UX4r/vCQ8m5mt8AhRyjiPTcgQsLwi9a7idbko
	 Qid2yorww98D8kRJH/E5rU349AYfKsJhVXcK12XcgvF7VKkeKWTka7+jleTRQalYDZ
	 G7aHFMPAyA9zO2HVXlxli/mJ275+nd1yRmiyfuy4=
Date: Wed, 23 Dec 2026 12:30:06 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Peng Fan <peng.fan@oss.nxp.com>
Cc: Alastair D'Silva <alastair@d-silva.org>, u-boot@lists.denx.de, Hans de
 Goede <hdegoede@redhat.com>, Jaehoon Chung <jh80.chung@samsung.com>, Peng
 Fan <peng.fan@nxp.com>, Tom Rini <trini@konsulko.com>, Yixun Lan
 <dlan@gentoo.org>, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH 3/3] power: axp: Extend AXP318W SPL support with DCDC6/7
 and LDOs
Message-ID: <20261223123006.2c5c450c@ryzen.lan>
In-Reply-To: <ayt1ogRrAr7jlN5I@nxa18884-linux-1.ap.freescale.net>
References: <20261123011534.1692975-1-alastair@d-silva.org>
	<20261123011534.1692975-4-alastair@d-silva.org>
	<ayt1ogRrAr7jlN5I@nxa18884-linux-1.ap.freescale.net>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 15:17:54 +0800
Peng Fan <peng.fan@oss.nxp.com> wrote:

Hi,

> On Mon, Nov 23, 2026 at 12:15:34PM +1100, Alastair D'Silva wrote:
> >Commit 61c2f29bde1d ("power: regulator: enable AWP318W SPL support")
> >added AXP318W DCDC1-DCDC5 descriptors to axp_spl.c.
> >However, sunxi_board_init() still skips axp_init() when
> >CONFIG_AXP318W_POWER is enabled.
> >The Orange Pi 4 Pro also needs DCDC6, DCDC7, and ALDO/BLDO/DLDO/ELDO
> >rails during SPL bringup.
> >
> >Add ALDO, BLDO, DLDO, and ELDO descriptors and setters for AXP318W.
> >Update axp_set_reg() to use read-modify-write and skip -1 OTP defaults.
> >Add DCDC6, DCDC7, and BLDO1-4 Kconfig options and wire AXP318W_POWER
> >into sunxi_board_init().
> >
> >Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> >---
> > board/sunxi/board.c     |  23 +++++++-
> > drivers/power/Kconfig   | 110 +++++++++++++++++++++++++++++++------
> > drivers/power/axp_spl.c | 119 +++++++++++++++++++++++++++++++++++++---
> > include/axp_pmic.h      |   3 +
> > 4 files changed, 229 insertions(+), 26 deletions(-)
> >
> >diff --git a/board/sunxi/board.c b/board/sunxi/board.c
> >index 3d1afec7c66..299faa890b9 100644
> >--- a/board/sunxi/board.c
> >+++ b/board/sunxi/board.c
> >@@ -586,9 +586,10 @@ void sunxi_board_init(void)
> > 	defined CONFIG_AXP221_POWER || defined CONFIG_AXP305_POWER || \
> > 	defined CONFIG_AXP809_POWER || defined CONFIG_AXP818_POWER || \
> > 	defined CONFIG_AXP313_POWER || defined CONFIG_AXP717_POWER || \
> >-	defined CONFIG_AXP803_POWER
> >+	defined CONFIG_AXP803_POWER || defined CONFIG_AXP318W_POWER
> > 	power_failed = axp_init();
> > 
> >+#ifdef AXP_POWER_STATUS
> > 	if (IS_ENABLED(CONFIG_AXP_DISABLE_BOOT_ON_POWERON) && !power_failed) {
> > 		u8 boot_reason;
> > 
> >@@ -598,6 +599,7 @@ void sunxi_board_init(void)
> > 			pmic_bus_write(0x32, BIT(7));
> > 		}
> > 	}
> >+#endif
> > 
> > #ifdef CONFIG_AXP_DCDC1_VOLT
> > 	power_failed |= axp_set_dcdc1(CONFIG_AXP_DCDC1_VOLT);
> >@@ -614,6 +616,12 @@ void sunxi_board_init(void)
> > #ifdef CONFIG_AXP_DCDC5_VOLT
> > 	power_failed |= axp_set_dcdc5(CONFIG_AXP_DCDC5_VOLT);
> > #endif
> >+#ifdef CONFIG_AXP_DCDC6_VOLT
> >+	power_failed |= axp_set_dcdc6(CONFIG_AXP_DCDC6_VOLT);
> >+#endif
> >+#ifdef CONFIG_AXP_DCDC7_VOLT
> >+	power_failed |= axp_set_dcdc7(CONFIG_AXP_DCDC7_VOLT);
> >+#endif
> 
> Have sunxi board been considered to use OF for such configurations?

This is for the SPL only, and we don't have DM_SPL for sunxi.
And all those PMIC settings are only for the really required rails,
mostly for the DRAM setup.

But since the A733 DRAM support is not there yet, I would like to
hold back this patch until we really need it. I haven't checked what the
PMIC default for those rails are, and whether they are really needed,
but for now we don't need them. This can become part of the DRAM series
later.

> I would avoid lots ifdef and use Kconfig to define the voltage values.

I completely agree, but the alternative (DT driven) would be much more
complicated. I can look into always having a default value for those
Kconfig symbols, so that we can drop the #ifdef's, and handle the
decisions in proper C. 

Cheers,
Andre
