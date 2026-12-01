Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124001;
	b=H5IQPd9wh9n505/ZxSyVhBJVhFhF/RC1XaamsQ1CUnPQ2609DW9npFNVQI7+Q+oXAzN6
	 cd32O9vaeuWFDnr/oB9UXT/NCvMAY9whKvbEblZCkLW/Y6Wh/Jfxka6UDqaHsWAIqTFOA
	 qRugDgi9UkF9bNVXnSUEJxWSBxsMXneNYWCFGT930lGs/b1tp2oy41P8dLiyQXcbUkEsQ
	 grjOdQl/++GRiajQ5TG9LduTuVJGM8uOJmoqjAemlhsQqBZ7sz/keAF2HYjljDjiSSz/c
	 LQiznx5MIJCdUmvLZBevOqlruQ6nyzxqrZ01P4YoVHbjrzaJda6bUXPjjTGbFKiyyzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124001;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Z0751Ys7eb9wQxMX8hw02MPSbgHEFjNN81YDhfz8uIw=;
	b=bR6Dm0Eq++xYxkpF2Dsm5uLxDJ94SjncP39wvoaFLGcG8P+b+8pFwk9qnL2acSsrr+Es
	 vOR7V3crsr7CbpilmBFBSGcybjhX6aVSMqcjHA4cbn3WCegH1sZlPGI7r2r6kPHoVPwTg
	 +b1ZJGwzuvwBAhuCGHNIC9+uhPWyCBni+2wTQ5CdbtpKrE+6zndxUAJ9sIQu5DwwTlCDC
	 IkXTXpui2supEevMG88cHrlemwBwbihSdX4anosMRqdFABYUDn+eOPGwJ0B8WBn/OM9Ow
	 KyWYdmRwz/iHu45Qf6o7Qe5qp6gBUJzTCMFP4PYzeToN7phDYIluyoozIc3X6029uGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AJuOdJBg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.20
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010020.outbound.protection.outlook.com [52.101.84.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F2A606A331
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 11:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F2A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AJuOdJBg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ou35Knkz/cUyjLDd7URrRaWrDk3danhzvEdJxcstKLixcL0jhIUBmBta46d2vGXKS8ph+wNz6vZVsRfT9Abf1DWRRksc3YF9y+zoXnJwgeAbRUa2cgXp4xtU92rOTi4P/ElONFizkr2keSOQ9dD5GmYY+cuIuZT7ep/U0Cmjr2QrNhAqfkIqw8sCW80W8yMexRykBS1xrYh8/ba6J5YPojp4IQ3IXq/VVDUNEoeZ00BmoU88z3UcmVXSc1Tsqr5uhMDeG2OdlhLTIwRdnaGIkEkMfYp4e4PzRpeeBY+OXgDzLwlF4KG7CIybgVvyYFerT3tAowrGBSbDQbfYSFtUNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z0751Ys7eb9wQxMX8hw02MPSbgHEFjNN81YDhfz8uIw=;
 b=YWY6IKBOQOtUmnVTAi2NuuL00Hxz3i1Bedn3bI9NOISH1ZghdGlYufhGvBr//w0NbvGK5H86M6Wc2RZdmU8iAtXF7Gk5UQiUftKYUx7RBWT/waNWbAGbJLKRJrC3iZiCBWOJ4uiOkw6oIR9B2Xy92Nrc7JojavA/0M9EqR62YKLtgsAlN9iLbmysUD+rnsLMF2gYMcAbK5UbTxVpOJzin6RxsD7XUjmMBoELEMHf0nWmiK3rKwW2IXW1Oto80qMYKzuwzEa7c0Z5TQ0Gg6CacjQAifJNueJarCAUCFKCPJ5LUdgF20pDdKOVWHpiCVikv1jDnS/4f9CuPrqfcOtS/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z0751Ys7eb9wQxMX8hw02MPSbgHEFjNN81YDhfz8uIw=;
 b=AJuOdJBgmw1Q8NNZ1k5pHT7yC6udR98JQtZloYdtcfBKuXEThDHYjIbxLBoP0xYZ9Ob6P6wQPqHEF7tRbC5M+psv9TMi5YyPXBs0KX6TF/U2pj3DevYTWUGkbS3Sm0FpIF/2+reN0Xi1sC/g9xrXd/oNBXmPOYbjM8jtk+vxnVN7uLYgIzpsc6mzeu7uNJr9q8YCrH6UZTUjotzesizohqX+ITiNPPwr/SZnejwqDjJjYyNE+62jirutHjmnFOdxEgiCDnUx0+T09Nq40eI14Ynqb1nOVjac/lI21vxz3f5Y5yHxekGM/MO2y0tCmTJQ5XdUI10gGP+nAplw9sJ/Tg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DU4PR04MB10864.eurprd04.prod.outlook.com (2603:10a6:10:589::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 11:19:56 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 11:19:55 +0000
Date: Tue, 1 Dec 2026 19:16:44 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Peng Fan <peng.fan@linux.dev>, Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	virtualization@lists.linux.dev, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] gpio: virtio: simplify with cleanup API
Message-ID: <aw6snPBIHXC-wmGU@nxa18884-linux-1.ap.freescale.net>
References: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>
 <2u5zrmjkks3dgwwlz5vxmxbetaxkansyeczmlouzlbt7uz7yi4@dcixhowciea6>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2u5zrmjkks3dgwwlz5vxmxbetaxkansyeczmlouzlbt7uz7yi4@dcixhowciea6>
X-ClientProxiedBy: SG2PR06CA0246.apcprd06.prod.outlook.com
 (2603:1096:4:c8::25) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DU4PR04MB10864:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ed4beb2-5e98-46f2-6346-08df4f9d06ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	NyjKkqavBB4OZLCkBqd+htiaxcgxX1Y6WFSb0qOgGx9gZYowYq61aJCtx6ncPlGCPeNcZ5oRbvPsSIhyTkKAtOUsmdiW1763S/E32wPp5NbaNDGd/IUiPzWtdND+B1di3LQ7IV8oi9XNA9taeOKjLd69rbXbgAV0QxXx4f5CB+/O7nomG0A5G1KxC6pgpP282XukJouxZdGMWxmGL2WV0YzkEw1/q/Z4UkFHi0XHFgyz4Ggao7wVeetM4sPAz9CbmpBqdpGmbiYbJ2U+sfoLVxUvzq5UZcRul9lcqdIs3WrNPbggNuizPvzgZwbSMgSlJLfqIgsMg+CLLmRyqig5qJiztjUn9va+YlyPSWjYBz1sl4zqp0N5s1km17r6a2GWSVhQpamUGOiA9YNEvSncL5EQbEATaqqBh400wl+zIoH2RfTZY8ZTlBvR1zXBRzXuDfP6KuV27JzPO/4M9rgVxdF8poBlC7dq0Jr1fkvq+LHh4FAXg8eSjJde1IToKcPQop0QVmQF50rDCdabpH7ELwysIqDuhy09KVKc8oitGWCE8riocTqd6ubyFTHnSfJMzqLPku4utL9iugjtuuhQ3eSelwHsGxUL1pl70/g4Dbo0nVBbEqxUYYORwcGTre/+nw/fVFifczINPcK1fQRPCEmJIe8iUVFzB3e5HEi/NCk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8qqRwVWCt2dlRMjxRR9R5hBWEg5f5LFNTQ6yUF2YwIy43YdAXNynoY08m9Sa?=
 =?us-ascii?Q?ahdSBapZ+1cZeAQH1siVGTXUTjCjiBdynegiIJxwvQG1R48+hKhua/6BHVAU?=
 =?us-ascii?Q?ad3duQyJUg3pQ9Wwt4Io2oAWjSa9Kf4V6zm2r7u/8Azw5qNYUXVqZ2xxis3V?=
 =?us-ascii?Q?rQzU/cGw2cUsJXFwi9Am5MSeXe7PnMAlBEQ4m+2/J6jgHn+Ko84MpydhoGVA?=
 =?us-ascii?Q?ZRBA9/svsCi/H89quSnwi3JqZB2ILXeOZDuSHUSeFYg3B116vlq5UTN0IiOv?=
 =?us-ascii?Q?zyVGd2MhV8fwE3iQJ/9mhXC9SN9V9e7BPHRweA0umR6PJWVoa2MuVA+yyCF7?=
 =?us-ascii?Q?uTeb2KZ2HlJtBYzBRS1S8q85w0TErpmubpZ0vui8IOC3WE9ZKD/4h+Mgf1Ki?=
 =?us-ascii?Q?dn3zj7ka9MdFMQRdg14KGnjfTjbHx9JwrIMQ4wbuggGNdZMajDp2My34Yoae?=
 =?us-ascii?Q?XVasEz2GZHjCqT4bryX/G5QKDsZJ2Z0UzAnSpvqRYOsUXdS4qm4OmHjjU6LQ?=
 =?us-ascii?Q?NOteRDy0B8/ONMNPcrUKZwHDzYviGjSWxgNfLN5lMe/J+sRAI3zRz/KJd3Zc?=
 =?us-ascii?Q?TwO0Z3U10uxZ9cOVyELn4TL6IR80JR4s33P6NStlxG6+BQ3+cUFFyAL7Kx6j?=
 =?us-ascii?Q?XCTKgF7q8SkBkUWPLwWhAdN8smsATdJZkaoPqM8Ri/SYK7i7tHmMZ7Pjqqsa?=
 =?us-ascii?Q?Wdg2yyFclD6QRZt9/HlneoxGjTOUB8VO1hl8pt65fqyDbJW8+bwcqODfulQ8?=
 =?us-ascii?Q?AZI2aAJ7zNYw2fEn9c4xSJlCBrEWd+ypYNc8Gh404VzOdvB364BYycGpfGgP?=
 =?us-ascii?Q?L44eA5OzcUOc8dUO0Jzi3tbZI6qD5IaCfePWWE37N0O6YYPDTUzE5+J7LbOS?=
 =?us-ascii?Q?P0q+mb6zVSRXei9o5C2IEhjWP/7P+tPmPTOupg80FurjskJPQ40DAUYrf9Rc?=
 =?us-ascii?Q?WgdSrhfEC6MwPmayTRy/4kt9DaVtuG7FbPyACQH2HNZsOoA0813t2pDESJV6?=
 =?us-ascii?Q?vzYwRfWNWu//hn6n+1xPXIviZSQocVOkgbXM7o8am7xb2buSJAJgmJT1P8XL?=
 =?us-ascii?Q?SSlcv85fzvDq1bFFMlksKF+LrvYwpRL4kD4ZhOUFYQzRAWtXAcCbAU/NAXKB?=
 =?us-ascii?Q?tgCDQ5dsLftN98cIGsX6rwriRO3Sn6oXSCmWEGAwPzSwexE/PcvWu6KtuzlX?=
 =?us-ascii?Q?E2Jn94I7wZtw0oxbtRaatJe0a0NqVkHJnad5v6tIrmeWzr+CpNYhhklvwkME?=
 =?us-ascii?Q?17aJ66364+9ohcwiQkQf8uFGNpkxlZJjQI/EJMmcnYjWuzZ61R9KkoZLBpH8?=
 =?us-ascii?Q?OY/b6IzLv82s3+yoMjMFzS26F1weuQ5HUdG2pINqHnmimZBsC1kMS3qXpJhB?=
 =?us-ascii?Q?JX44B3QbsnCO1mixFQAaURClWt+6RtHcz9EIDpIjXPZ7ru+189JWbFuYdKlr?=
 =?us-ascii?Q?9mBHAC0WNQnZsBbPhe7X/eX+9tjQD/7DggYSI7hmIfBq/NXJEd7pxbERDoFR?=
 =?us-ascii?Q?6XCWs6eyrUrSgCos+NaFil7Q39rianH0thZq5s5lRRaMXoVRD9kWp5FVHabB?=
 =?us-ascii?Q?unS8V4Y6iNwQuiBSk/0dn0CxO1H9gh2zR2ZG94t10IGUySJlV4nROTY2Mb6c?=
 =?us-ascii?Q?isenT19UISMPLDLLLXXhL0uq25Bhn3D++nZJjeSnlnDXr+bYo23Ac48S2uhO?=
 =?us-ascii?Q?NmoQbb2Tjm1KK8p/ajhvxGM7m3+nca6U+sHLeKBFJqQUitl8rDgf5vID7Ywb?=
 =?us-ascii?Q?VRnGjgCZF0AK8Osvk+CtFKvQWDXBWvkZwGtLjJWdlOhcZ0ZQk0of?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ed4beb2-5e98-46f2-6346-08df4f9d06ef
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:19:55.8689
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fK9SuueAfbegPTSnV783em6TVHlUsnPPiIIMTdYxw96nprlwW3HsTZle5Md+9LNRIUjhGHeEERnBMYi34s3j6awP4FbfkageVSUfmDjYfPKiuEPhUDMqHLD8KGh/luDP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10864

Hi Bartosz,
On Tue, Dec 01, 2026 at 10:52:35AM +0100, Bartosz Golaszewski wrote:
>On Tue, Dec 01, 2026 at 01:21:46PM +0800, Peng Fan wrote:
>> From: Peng Fan <peng.fan@nxp.com>
>> 
>> Use the scope-based cleanup API to replace the manual lock/unlock pairs
>> and the goto-based error paths:
>> 
>Hi!
>
>Doesn't apply on top of my gpio/for-current branch.

This patch is based on linux-next/master, seems some patches
are in linux-next/master, but not in your for-current branch:

0fa38ba784896f2fc gpio: Unify style of various *_device_id arrays
7c01eb6861833cfb9 gpio: virtio: Use a named initializer for virtio_device_id array
d5d4132419a41d711 gpio: virtio: convert to immutable irq_chip

This patch is not bug fix. I see your gpio/for-current branch only
has bug fixes, or I may miss-understand.

Should I repost this patch based on gpio/for-current branch?

Thanks
Peng

>
>Thanks,
>Bartosz
>
