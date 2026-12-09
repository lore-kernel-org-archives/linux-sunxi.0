Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812884;
	b=Qe3so1rBn5YaHpFf0sjieaV9hgfeXO5ys9rT+TTJLIXjrvdaLB9sLI4Q9bPUHv6mLZ1E
	 YMuVRX91Wz50TGjsveQA5qUXOp4sjG7KLKC+cGRFyiqOq178Mus6ZyiQwNOziHO3i78UM
	 y0WT8hrWNwwlgW+JGhqo1X2CPQDFBAfSMU28e6vN+B+2HH+OGcpkCgL8SDESz3UTvNilH
	 2L50MdyBLVHA+RQutHIvzOksXRh1xyXqrlbjcsoInkNdCiPE3imahiLCUTmJ5Ucb5rw4t
	 lSPwP0BhcbpJV0HbwJPWNvplZEt5ZFTnZh3Z5IL4DqS+2Hz31lowczsrY3/25C8F7TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
	b=k3KFg7A1j4+E33RQiqDfREUXWRc02YtTJHhesYE0nYbxVESyQyvgXO1p1sc6EO3Od14Q
	 JZpxjsbYNy+HU9MZW3oUopJQDrDjZrC/NOwJhda3+kuRi0m/m5mv7I1MJFO0bLERVCp9C
	 zTkoQGEeFcTcQaZaf5xps+Fv8bxyrEE3B6Gw6KKyKvzzYVnTnh0tlyTz1szPCN+ZFtvGf
	 ztvLFYo0LNmo2Ckfdjr5+tlAIgoIRuZFX30YBjNLDlvg3clkMA3tVTFIG7zGTmR3lO4vH
	 CBUSQ34Kow93YWhkda8vBVdLeddsVpsscQvUp5VnupGoynNankD+L5xswV5E2ggcCVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KpzPTQr8;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFE0606A338
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 10:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AFE0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KpzPTQr8
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385d8a00598so989380eec.1
        for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 02:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812883; x=1797417683; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=KpzPTQr8QC4+NUuuPKgDOnyy5taIXUBoS3fGT19fB0DDE+6wG602bMsb2AolOaVkG1
         Jq2JSacAp3EFhRG2gMe71YomoPNmsv6B2S+VsxCnfD4Le9JJO97ekISpQRjHI362uObb
         oM9Fqb4h/ALVmTUjc1OUWvKgOf1n3pxchnGnscBm84L05TAsUUvuYk9o+9NB2z3g5RkB
         KY3WVN5ah5MrP7nteyTRpWvp2bDEQ2+VWIx9PjPfBmd9yu+rSgp6bJl3m6+1hFvZDW0/
         y7lafPDM1F3T1g0r7cYXehfqxaag/T3+QLpL2RfC5zOuSUUEoDOvhiTrvz17yKBTj4Iy
         DMBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812883; x=1797417683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=UZkmUPdt+L4tLxRWBAhygDnKUsfWMJ+ji4xfwJssxeB+2dqp4Y6ph3bc+zb8SJLjB8
         kz3S/AXdV8yBbTCizdjFGTDAtlm+1YWkcNFYvtNcixnU6r3rhIlWzLrXkW5aTDwQaKW+
         oS8fBcrE0v9K//Ny5Wwy2Ksfvz2OOmExEpfeRhix8HbTMYiK2mJ+SnnNl7dtxozZoPDa
         cyLeSA7vddE3O0+/mFR6X8cE8il50qlXL+fIn2ZGGsWHUamdusOzFNGdBr9oV1TMCeR1
         cRyoJVn0uC8qA3CbU+QsPEJ3z2fgkU9J/rXX55WDszYTbbJ5LKvISU2qIRGm7QGxTij2
         EbeA==
X-Forwarded-Encrypted: i=1; AL+hErGI5mcqlNdpnbXgHyPqkup01PQ38aYasJdpCvXlU1D24RH2oUxghSmUKjycstCmsi7yY7THGUjdwmbpig==@lists.linux.dev
X-Gm-Message-State: APuU4Z/nnYP4as7em4dYVAu3p/jhNB2oVFacv+ZJXCtYRN7bRlAGQGId
	5cmdOEqsBQv4dNTBU6BsqHfo0vT1WoyFxXlQNhskSUVI4QWaWN614NaX
X-Gm-Gg: AZFdTZeCIIh6+pxoojRUm5qbguKvvgxjPgXdLb03H4dRyiQP+5O5uJ8eUhX6lI2ihWM
	+HVRYmwA9v9C8lpQagyn/3B5tth2H9c2ztmrSfu2rjmMdJ9uUm4G+HDxAA3TDK0eBD2dshSSTB4
	OCgIkABVmr0zMCDjnBiqyXEVD7ZrX4kYcV8JHwN0wHL5QsAiVMHKohjwfEGOGVduprh5rnFlDAQ
	4pxYm2vHCkjPXVqZxC9eZwFxzp10NvCE43eYaD5+Wx0Du4Z4w2BCrT3ERbzFD/4uiEPICyRQJzG
	syWlaoiu7b4EsWW1Gj+byGirW7C5C7qrXGtfZHRCOKelaDsCjDGSIEA7mDuwJ9IvxVbgjXFQzNB
	HtKxd3o6tzi8og1ZG2CD9PrzgLCeK0tI1LQxtl7vi/iU23f0fNRU0roic37M+M7jFYdUWJdfPZr
	BY6dd3pfIxZK7/e2jJNEOftpZ/T8WJR0lV19j6nU3bZ9+w3sBc3UjteHtWVpSNRJ2CJjAEJ5lrh
	fT5+CCnYBLgUNWaouHfOwHuokLIOzJTnyG2n1MbHxyxAUVILWv/dqFDXvHp9Egx68ZTglUx2Shz
	MQubrHc7HIqcbsHeD8kn9Ud8ZNhkpnnS8nI6j4F5sq26XZDwwM9H0Q1c3DljSo10tDOq33GTicA
	D15LHQTa69TGTueA6LL3tVD/vdnBkMs28fH1mrAEoRF6tHqQ=
X-Received: by 2002:a05:7022:e80e:b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5fe75fd7emr1866345c88.4.1796812883436;
        Wed, 09 Dec 2026 02:41:23 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:23 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/3] phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733
Date: Wed,  9 Dec 2026 07:40:25 -0300
Message-ID: <20261209104025.84201-4-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On the A733 the PHY0 control registers (ISCR, PHYCTL and OTGCTL) sit
behind the OTG bus gate. On the D1 and the A523 the MUSB controller
holds that gate, but a host-only USB0 port has no MUSB, so nothing
would open it.

Take the required "bus" clock as PHY0's extra clock for the A733. Init
enables it before the first PHY0 register access, and exit disables it
once phy_exit() has finished its own register writes. That doesn't
cover other code that touches PHY0 after phy_exit(), such as the detect
work, which is a separate issue. PHY1 never uses phy_ctrl and doesn't
take the clock. The other SoCs are not changed.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index c918085a9281..cc3c9732e36d 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -106,6 +106,7 @@ struct sun4i_usb_phy_cfg {
 	bool needs_phy2_siddq;
 	bool siddq_in_base;
 	bool siddq_before_reset;
+	bool needs_otg_bus_clk;
 	bool poll_vbusen;
 	int missing_phys;
 };
@@ -843,6 +844,15 @@ static int sun4i_usb_phy_probe(struct platform_device *pdev)
 				dev_err(dev, "failed to get clock %s\n", name);
 				return PTR_ERR(phy->clk2);
 			}
+		} else if (i == 0 && data->cfg->needs_otg_bus_clk) {
+			/*
+			 * The PHY0 control registers are behind the OTG bus
+			 * gate: hold it as PHY0's extra clock, from init to exit.
+			 */
+			phy->clk2 = devm_clk_get(dev, "bus");
+			if (IS_ERR(phy->clk2))
+				return dev_err_probe(dev, PTR_ERR(phy->clk2),
+						     "failed to get clock bus\n");
 		} else {
 			snprintf(name, sizeof(name), "pmu%d_clk", i);
 			phy->clk2 = devm_clk_get_optional(dev, name);
@@ -1035,6 +1045,7 @@ static const struct sun4i_usb_phy_cfg sun60i_a733_cfg = {
 	.phy0_dual_route = true,
 	.siddq_in_base = true,
 	.siddq_before_reset = true,
+	.needs_otg_bus_clk = true,
 };
 
 static const struct of_device_id sun4i_usb_phy_of_match[] = {
-- 
2.43.0

