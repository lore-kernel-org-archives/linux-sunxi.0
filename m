Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796634559;
	b=wTVoEJ+WJAKzXtJOj/n/N6zPhL7FvX2FunNzuZ1TWMj3FcEiWaWmTgTts5L9ZhfweUv8
	 ErTxcuk86Zm1796XVFRM4S/TmcOcwohSrI+Fysa8h74oswrkKPzPy5NAHBnTTrP9fgDC0
	 TvHf++dh0IMqJ8IuictT6FFMeIV4A+V2RxEny+HIAt0qv71woZvLLAhkuNOyQJYLp4eOW
	 u3kbHUL11BAhAi66anPYwaH5tJ2l1RW6TjMgI4TzADbbSYTEKEsBRpDeXBT+wWikM/M8Q
	 Xz+Dvyt+DaPsG37J/lhQqddrzzfcGaAJPySqkLJ8ot8hGU56Ntet4VRhOMKL5Sc5OxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634559;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lIbfSMSVJqAO9+GRt8Cf/ityd+xTl89NyP7wvJmtrUM=;
	b=qgvBELqebFcxHIcPiFSCsiVE+qwmsjcFxDy/il9ptxq5MujIB/ACw+E0D0kgYHflXndB
	 0nGeaPG5JwBqdBbF1Q+o6tMGIenyTR0AKbkb+nBSyieX1wQDGvY49bi1Rhz+1YpOY2J1u
	 ixFtp5+IdFFElCGWTeIs+yEIDPhGkDJ9Z8ONxTofADqjyk6KBXs5KNSiW89/wQuCrVGqk
	 SO/EPy0bL3L6yMk9IrYN9anVIYsyRp/g+SeCsdQu/SZd2A4LjIPa04hcmp1IdKl/fYUzQ
	 VKGRscS4UGlMQKmXAoTl9YRsOEPEZUVCuGTH0HwSpXdPaNLAzKOoAa24pXI7rhEfkkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tHLyFDVD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.4
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011004.outbound.protection.outlook.com [52.101.70.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AD4606A31D
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 09:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95AD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tHLyFDVD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n2AXCg7zuvT8uHzLxqpy6Mpcxqdu33MxSaYudBLc5JQj6ilkg395NWaTSa3ai4lRxEpiKIUHcuHJ241467segB6k+rIf570LuebXrlS7G6uMcnFWxTmg/JAnqj1+NPRbHRcJ4gA5TgPkUk8V1ttBwms3lFae6+6MENpBHaemjfbXXNOMVATTkvuPC07TpqPHIkMTosKy3iR12XvZ7NpefexpQfOZDGLJy+3dwSL1zcOAtmqIv2QIt41rxx6GfVaanw/92jO5sIVgPmDNRZJIO3tAZaqMOcBrpvF583pCn626J/WdzBVPNJKmQ4fZwKUoPoUuPxQGE5/NWx2HHxR8rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lIbfSMSVJqAO9+GRt8Cf/ityd+xTl89NyP7wvJmtrUM=;
 b=LLD1pmzMHUWIqeEOGCEy6SvCmCmCs6xlnUV9hhJR2QldXmtQlO41FxdQ/rmxUg+r8RYdLiaMHpKTuo+oguGMT+omUR7fVnnIDxSghFLlvq+AkTlPUsWYB7Frm5H9dt432bypaGCpwQuH0D6lNX6bCj84mQbVx83LrjqxY0NqKWFbOFdaptsBJ99+QNQd05teMq6O5PAZsfWJkFGhysUNELlV4rrSvvCJ9VMJw670Qc8gsoX2EBEoeyv5w1i6RYfIXSw2qH6/GwNrcRCRR2iv2S9KTYx58NpABNXgFr9p7QIa2d29MOLecythiwmCxm1N7I/0cZOiLItvzOTcPlz7jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lIbfSMSVJqAO9+GRt8Cf/ityd+xTl89NyP7wvJmtrUM=;
 b=tHLyFDVDZMI1iinQaeDAXoNNutKSRjo5RDrI0WTHUmIKZ0M1t5L+iEySgeyQDVuxoK22y4Ttq5W8AKWyvqJftil7gffII81sUDjxH4xvxiHVJucFmwuS+gsg71zUNN2F5WjGb2vi/cbEAofZb1+dCsrFGW9sgLbnGgsOioDe72BqIOdOoUVCugulTteorYY0xNJ1a+6Nk2T/2DedVP83co6tLBxDPC9ADU7CqeKxDkjbEhk1trOeMV9r1NNwitMDSuK6cFYvUmIZc+UE99Fnnxy8qxsZjN4b55ZSpt8nz7De5kvaJsK3aAU5+qcPMJtULvs5PPnXZGiEQyFVzt2eTg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AM7PR04MB6838.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 09:09:15 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:09:14 +0000
Date: Mon, 7 Dec 2026 17:05:50 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: u-boot@lists.denx.de, Andre Przywara <andre.przywara@arm.com>,
	Hans de Goede <hdegoede@redhat.com>,
	Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
	Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@gentoo.org>,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH 0/3] power: axp: Fix AXP318W bugs and extend SPL support
Message-ID: <axZ27tFBpwy8SJjK@nxa18884-linux-1.ap.freescale.net>
References: <20261123011534.1692975-1-alastair@d-silva.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123011534.1692975-1-alastair@d-silva.org>
X-ClientProxiedBy: SI2PR01CA0051.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::6) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AM7PR04MB6838:EE_
X-MS-PublicTrafficType: Email
client-request-id: 139271a9-29f1-4a2a-bc18-dbed7a133147
request-id: 80c90c48-589e-4075-1ffb-08df5441c398
X-MS-Office365-Filtering-Correlation-Id: 80c90c48-589e-4075-1ffb-08df5441c398
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|376014|23010399003|1800799024|11063799006|6133799003|261021121427099003|22082099003|18002099003|56012099006|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3lTHhYfgNwemE1XV0PR9xvJOKvXRDzFCSPYYdHFjYR/AeLT15iTwgGZoXP+KcyW/7uXOfLtaOsW5iPbdIAJ/a/Obq/AEgThyDnuEQcngATxPIqV8+J1nMRHdLtRSyQRZDliarwemLrbA9IOzgcd1gdAwAeI6Kp9YHXd/wjQ+Y/UmPy/6aBUhM5vDbdC6I2TEoXJ/UFxpe2ac1W6ns/JuhlKfSCZhnUzJ2Qi+le5cL1H1NQE48BR3GpLFDFAFP9D27TcexJQccn1UhH4+xN3xLaFfTb247jyOICO0fSY3QeR1u6NCSI8MSFx+cBomNy4g3k9k1BvaWPB3ES0vgKrudnbgDksdgSXGTe/FWEycbVartT1ThOOfPQMIujSBQYEu8NKO+12yLlkmy8x3+3UUZEBcXMItokcy7Lk9NJEu55+wQU448q4hB9IwD8Zw4GaePJaEa7MmLIZVDbtQ++KUsN3x/dDma8FUUiqOWW0YTvY0uNdU5aQrvgWUFDXBuhRjrf+QP6Lu8IsRx7VSzrirHOH84eKIIcyFY2j7r6gwldEVet0FW9CBTWY3smkNqDzIl2PbTnDV08JETvwI2wt3oKSWadLhSY2M6N23Z9Khe6ZQHDvoxtJG9D2jsk2DXPHCf7gBWcMiSb8NdM0YanK0wwV55qY6ACxSmJr0wd1ELlc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(376014)(23010399003)(1800799024)(11063799006)(6133799003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nY6vDkVpd7HZGjRTdEAVT4SUzXYSTegy7o0OeO47RpYsKowt7CIw1gdyIcnB?=
 =?us-ascii?Q?KXOydqBs9V7kLgHMNZGnq32HIxYHJRYEhPLj4gS1NDQ4kq68kHbOUc0XKjFP?=
 =?us-ascii?Q?XHB70DaEiS5vvimn2EGQYqjbJZB661gg68o6EX/whwrbXnc5gTL49NKN9xYs?=
 =?us-ascii?Q?K3RESQr+3lz1Ic9rkTVNCAmsminJSoHgvWt8cr9cNngreyb2LOHJI3FOo0wk?=
 =?us-ascii?Q?3Jcj9qpw46vHT9FqWweLtwEo523wqADtFFDf5gXIuE8yQSefiNXx1QRZIM8u?=
 =?us-ascii?Q?W6RtC6i2zv0YLYE3uUkzKgHPo+xZin3XojQWDvnns4VXy7fSHaP7Rmtq+J6t?=
 =?us-ascii?Q?vNOUg1PUB0pBwT+AgdJ7946VIMVnCJCHQzwDjWctqh9u++auM4ERCuIqadMD?=
 =?us-ascii?Q?iq6IgzN0rb8MQJhqC38L47IddO7Xnd95xbBlS3TqifhJCqL1qhLLObMkQ4eG?=
 =?us-ascii?Q?sg5BjmjGzgY1PDp++S06UqmNWXtwT0PaOGWxpUGNNb9bVZBw4UWZlI8t5swt?=
 =?us-ascii?Q?lBG/CSgZ1dYgGAxEaS4Lgrl0V+97kO2p4izCBv4Pm6IysRMj4QX4lnJITaXJ?=
 =?us-ascii?Q?6a1M2NIUW/yvyxUR0nimRKsNKo5FcwA098sxMfWHv0dS5jBbbeSbjUK5x4EN?=
 =?us-ascii?Q?nXGhomZTg4QsGJo3a1VZUricJcwr36mWp4784d1iGcZ/2yCL+j3srUEXdKYd?=
 =?us-ascii?Q?p5tK3ePUAZKdXxaB7V7iBbzWA56OxYTit4SfDkxmdS2zzHD7BVKBNrEDTwGI?=
 =?us-ascii?Q?AYFDk4PffvoAImzR5vXjd9cO6NXlMbtvHS5zgH+KDN6/eHMf487qdBEAajHD?=
 =?us-ascii?Q?+6HGW7/aaovG1mZueBbqnUODRMM/BvsNR74DXNusIzTJmyG8PlGVt2oitPb5?=
 =?us-ascii?Q?Zaf9d8+gB1GHQh2yujdJn8tAFUZIy8NnRWla0T5G0ASXVjTN8DaM7PFvfD3W?=
 =?us-ascii?Q?2/Gm0nACA+1oXCpjTnIxMNKgoPDN6dj3peRsP8ol0SoulV9Nr+maLn85DrZL?=
 =?us-ascii?Q?WkjXTOZhKv30Y88BGFGx6CawWutULFoxQMZEi2ghcLrRKMPvtIL523xxq3I6?=
 =?us-ascii?Q?M+crV6WpVQzBY5NcMD9Zd/c54CflsoQp1E/plNlPiJLTXQqWaC41bp0nDvpJ?=
 =?us-ascii?Q?nQJauCjW0ogofCAIC2SoK9UUMc1Do98pbpxmEor7QDJ8azuhvN5ZTpbYTFFR?=
 =?us-ascii?Q?AJfySP9iF6ZMgT+1k5Q48nM9m9ZMI82+ro3xcVHR2lWkCEzT497Y3nGQbaif?=
 =?us-ascii?Q?x24lfBA9Hto+NAeiY+VjT4021kzXIYqvsSdVt8vvAxhy/m98aRdWrs8eautO?=
 =?us-ascii?Q?h/FfcxpvZ3H2pxINeCIhCLB29MNjgBkhosSYWU0hywN39zdoM+wR624WMIm8?=
 =?us-ascii?Q?4F3FB5C+65VM5/z/rBSWJvhXes1JAds+yBk4OchPHYZdl6qQNihfb0lHQpA2?=
 =?us-ascii?Q?FDr5CO5VwdHfxliGoqSl/wJfcIdU1EuMxdU9Q/stdIngGgvEx5jU3nISreoP?=
 =?us-ascii?Q?9+snQ/1iIAI/3oTqtPkq9i64a1e87jSOA+nLTQMMiVx0pK+l+jru8wCMU9WO?=
 =?us-ascii?Q?NaL+ebtIjvFv98+Q3ckAjsDm2ganm71OSCabTD21VRKD5ejDCdnaDh5OLKzu?=
 =?us-ascii?Q?riV9PAcwvQDLBN0Ib+LgvfUwtkkOxp9bMs7o8QLJ1NifEZTcOMxqfcaoLj+X?=
 =?us-ascii?Q?M+EnNCgzHrmwYICDxnOlJgavStq08310V9SrJtq1QCiAyZ3LTYaJihlVz11I?=
 =?us-ascii?Q?7FLj9h+Uh/YkesEtYvk4x1m7XcMZnzLJGMBFZWwD6rSO4vyJfwoG?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80c90c48-589e-4075-1ffb-08df5441c398
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:09:14.3616
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ax4or28vAwA9Et3QywCIDa5c4IdBWezHhMO2KK+Qk0kadd8dYSSAaDsARkfW5NvPK6o4jVYhAiv2P04/2uaf/DXlbhkgAyVGv/daUi3k82xMJyYVjdH6d0OBzojjbHHQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB6838

On Mon, Nov 23, 2026 at 12:15:31PM +1100, Alastair D'Silva wrote:
>This series fixes two bugs in the AXP318W PMIC/regulator drivers and
>extends SPL power support (needed by the Orange Pi 4 Pro):
>
>1. Fix the ELDO1-ELDO6 voltage mask (0x1f -> 0x3f) so voltages above
>   1275 mV read back and clear correctly.
>2. Use register 0x55 instead of 0x32 for AXP318W sysreset poweroff.
>3. Add AXP318W DCDC6/7 and ALDO/BLDO/DLDO/ELDO support in SPL, with
>   read-modify-write updates and -1 OTP-default skip semantics.
>
>Alastair D'Silva (3):
>  power: regulator: axp: Fix AXP318W ELDO voltage mask
>  power: pmic: axp: Fix AXP318W sysreset shutdown register
>  power: axp: Extend AXP318W SPL support with DCDC6/7 and LDOs
>

Applied patch 1, 2 for fixes.

Thanks
Peng
