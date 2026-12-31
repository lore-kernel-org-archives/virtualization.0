Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.103.66.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798717095;
	b=gew4DWynDqnOfF5uBJiwJEhEDumHPpMfyhoIDKyhdnLrTKkmlSnz7XwlkAULLr0vB3aA
	 wRnwMg06mdD8Uh+naeL6S53A5JtLpqvvkDlWSjJyIxl+VgXdtGQGKj8gJZDREQllyAxS9
	 ikWGnkkD+hSVIAZBg84a9/sJ74JXRBFoMU5FFAplC32cqry6K6GyQlQUB4dXvS0HgaHpP
	 hhrWtnvT8lpZ1FrJLP6sHLVmT/6UvMmpsbMJkX16QEzybi4+OXgr4p9CZJIbu70shS8Y1
	 w8F6GL0y4mxshlncfI6+RgQlVkPFHhwypXAHFXDsxk6OwuEjalwhs1aOfxtQ3jUlqRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717095;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=daOHjPgxZd8fpcTB71ZnZL6dQ9gQw80naJkz+bWJjwQ=;
	b=EdfhjqNypBWzbI9OryHsrSY8bj5OEVWdPnjnO713kVCQT/AWJbN0AaFNtcVqdLvQ+UIv
	 SXCdhGYnW3ct3uUfO3uhp7KujaMj8AgMLl+ALZIRi24gP5VNemZaAqV9Ws5UAnvj4LVa4
	 2pICHTvOdC3KIFsa7gKjOgGuzndLGTc0Ppfl5ITqDeEivF8FS+q9gfgZ6+HuMxC8oE/vL
	 Bl7Wm2J0l7UTdhX3M7fj/HLnS9n2qy8eoGVGl11Aa5ewy/NCOdxmaVZpyqkMesqF9bt0f
	 e29ygF0YEhZxNVsdgqdsgoF/CWcJYM2IYdjZjyxsAQ0H2cqzGwaF1k5s+ROzbThWUZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ahF5SnFL;
	arc=fail smtp.remote-ip=52.103.66.31
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011031.outbound.protection.outlook.com [52.103.66.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4F8606A685
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 11:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E4F8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ahF5SnFL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YthieKRyXaqCgPOmZpQqH/LyiYsxQuAG1EJ3wYZnqjfX7+ElIU/hIfRM/Kxo4RuY3jbQvyjLnIeASdO8l8CQ7gf5BFTBn6Xdpu3B22WWwvxtt4bDFn9UnZuWUD7HSbmUVVRpHCkKl7lCdIpUu0N6LDnEXLsG5qwllIkEGsWjeAIfCP5tobRdRuE+7g9o5ah9NypJoHqsiXFDRxYJCDHQ7LxSf+cNULF4C7K2PoRaVYWYvWNtnkHXgalE8zKNaFnvyvG2u4c+8Xd5wgJ9C+Lti1fBMwP104LyZhvF303EnRgNcArodLtS5cAhmHWuFzQ6v82eTU7cppO1Jia+BCcFUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=daOHjPgxZd8fpcTB71ZnZL6dQ9gQw80naJkz+bWJjwQ=;
 b=kTKu8O/BO3pSuKEcuIXkCJ+hn7f+ilM/Hh7c/xbt4EFBrumTsMISoSIBZ56uUpyG6YGCK4ryTBnDm0Z99uPeOAz5hxiBPAuxyzZd+1Hd+uyAReTUCzmKjQYpODOYLS0ZlWSD0x3T3AVFQXKOGqqT7xcpEWUaxOSFvWjglsvAaHE1BEAADUl1Un6qUiHpJFemBKTk15WkXIkHTWQUrxMCTTdirYuw3Nild5QxwpcUu6IoRCWNKFt+TgG7pJI4Dp1+BsRd/vjlHJFA4vsVek32leb2iRwq8UDh04/VZeDN8xjY/GQGX6Ds7rmrM39yE7erBwdxXqtxzR4/COjtrcnuZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=daOHjPgxZd8fpcTB71ZnZL6dQ9gQw80naJkz+bWJjwQ=;
 b=ahF5SnFLPv0O32jPLwGKAwcOVvHKZdJskgfMbuEADbxrRUqdIOQEahWs4vSBwKNyIYYmL1kCtf8f34U1hHLPALVzvme6bJqzAbOWpmUD25IXAFJmZ/ZtTbj+1d86LYYMOzXVflCORywvXh9ZwhMmpYcdWjW48VnOn2052vLHe/kwxsmP0B5RHyx2/yJv6VtIhC22nK0br0jSYNAdBciT3wQ0K/Z98J1WRD7JY6MU/ulXQ7yHZv4F47kkL9WWtG6PJH7XYIn66gcvu1lthmzU4q4R4TB180Rsf2pBwaZ5XU3xzeO2OcZKJ3JD4sEDkl5ajbhgGcmpPeNbmESYppbGDw==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYYPR01MB6620.jpnprd01.prod.outlook.com (2603:1096:400:e3::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 11:38:11 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0779.010; Thu, 31 Dec 2026
 11:38:10 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH v3] vhost_net: do not busy poll a virtqueue without a backend
Message-ID:
 <OS3PR01MB1025151175E87349AF5D0F934E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "=?utf-8?Q?=C3=96mer_Mete_Kaya?=" <omermetekaya0@gmail.com>
Cc: "Jiaming Fan" <fan.jiaming@hotmail.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, "Jason Wang" <jasowangio@gmail.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>, 
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, 
	<netdev@vger.kernel.org>
In-Reply-To: <cd487c8e-79a8-4bb1-97e2-268e5088859a@gmail.com>
References: <20261231093431.296805-1-omermetekaya0@gmail.com>
	<OS3PR01MB10251BE22A23870BF6C6A8092E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<cd487c8e-79a8-4bb1-97e2-268e5088859a@gmail.com>
Date: Thu, 31 Dec 2026 11:38:06 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SEWP216CA0152.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2be::17) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <00755fa7-ded7-4453-9fc1-386d01317423@milk.local>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYYPR01MB6620:EE_
X-MS-Office365-Filtering-Correlation-Id: 65dd744f-3da0-4da1-4b35-08df67328c01
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|12121999013|24121999003|25031999004|22091999003|23021999003|15080799012|24021099003|55001999006|13031999006|25010399006|41001999006|19110799012|8060799015|6090799003|5072599009|51005399006|261223233016899003|40105399003|1602099012|4302099013|440099028|3412199025|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?U3ZjMHRXOGF1ZHdMSW9GcHVmRWw0UzhCRWlLT0M2R2tWYS9XUFFUbFc4S0FT?=
 =?utf-8?B?MVEwUWV4enJhMzdFR0M5RHRmbHVzcnRQWVJNN2QxY2xINXljaU5PWHN5MnZx?=
 =?utf-8?B?K1BPOVdwanQvWXQ2b25VS1FFL3ZNRCtvMFk2aFlubGtXdm90Y09FVjRVTjhG?=
 =?utf-8?B?Yy9zK0dwUXE4eEpKYUlKVE5jN3psOFNOOWdMUXd0cGZSelRreTIwTkhiSEp4?=
 =?utf-8?B?bjQyVlRFaUs1MEJVb2VYZlAxcndQOWJNenprQmdFYlRudXdzZDdlUmJmbnlk?=
 =?utf-8?B?Skdpdnl6SDlqK3pUNHJZV1oxSGJnTC83UWR3dC9FZm05WU9lbzZrL2V5MGJ3?=
 =?utf-8?B?TFRyYmNJeUZrYmJOc1UzMUgycEFVMFNuR1RsMVZuNCtwSWpVQ0VHeWtvYVFz?=
 =?utf-8?B?NitHc3hMUGtaOHVTZmg0TUFNRFdzOFBTREtiMlZDZWVEcXF4dTk0bUt2L3Ji?=
 =?utf-8?B?azl6cm54Ujk1VEtWUGFkeDJTMG1lMnduOE01aDZNbEJpRExCbFQrTHc2STdI?=
 =?utf-8?B?UEg3SlFCVmNLeFYzSGdtd1hGbnF1YTJLTGkvWVhucnM1YUlFQTgxZy85Q3ZQ?=
 =?utf-8?B?UzdvSVcwK1I4by9uMWcrYlVQcUIvbHlrNVVUTVZidDN4OGhnaUQrS2RGTG1Q?=
 =?utf-8?B?OXh3R1lFRnlPUFJpT01SZ3I1NXJ5WlpXMGlnR2E0cmZzU3RJQVVNb1lEYS92?=
 =?utf-8?B?WDg5WVNyRnlYMHhnM1FZQ1V3WjRxSnVVSGFXMThpL3JzVmVzWjBVWVdrem4v?=
 =?utf-8?B?eVIwbUtWUlVZZ2F0MEM3WGFwQmsydXpLWlpneERIak81UzVrN2U2WFdFRG9t?=
 =?utf-8?B?SUYwUDhFZTBlNkVzY0tnblNXMTJzT2tlZXRucWEvWXlRekROM0VJUk1VK3VX?=
 =?utf-8?B?RFhacy9JU0Y3bkhCYkdDMWVqaHpjYlhFUlZVSU9XWXZXWlNvVW1VMXlyY292?=
 =?utf-8?B?NDcrOUJhMTZxU3ovSks4akh3YmVQR0s2QStGQVFwYTg3NmFBMWNwTkp0VlR1?=
 =?utf-8?B?M3B3cVhpRnhRVUoyTm8vTXZqQkY1b25FK3lublM0alFsd3hVQlk4SzV5Tmho?=
 =?utf-8?B?Smg0ZXJRY1g2Zi9tZllLTjJFR3FkQTYrRVdBQS9BMnpiVTM4M0xuc3BjNXda?=
 =?utf-8?B?NXh5NkVpaG9reHprMFIxVHdCRVpmRWxrSytrTVMxNjh0OTlLZm1mL1F3Kysy?=
 =?utf-8?B?Z1VhUVIrVllCRmNOU1BLRkEweG1TajJTNEdOZFlYRkczbUlsVnVNU3N6SXZy?=
 =?utf-8?B?M3RKYjUzdUNpT1kwUlhqVkJIaUFZbi92OHRpSEFyMlJ3NGt0ZURzUlFaemgz?=
 =?utf-8?B?VDRERFl1cThRRmtuNlVERUxjMWcxYU1ZY25rUXJqYUlHK3ZNQnNHbzZTc2dR?=
 =?utf-8?B?TUpRUUhCRWxDQmkxdUp1ODRkVjNJWG9LM2Z2aG81SW1pSzQ4MVRJWm5kd3Fw?=
 =?utf-8?B?c0dEd0I4U29mMlFWN2pIaUE5RHJhdjZPaGs0d09KbXlZd0RkSERTcnFmRlZU?=
 =?utf-8?B?TDNYL3Y5R0ovV2VNckNNZ1BUZ3ljQ2ZpUDNxd1NJYTZrcHorR1FyZE8xUnZJ?=
 =?utf-8?B?OWRRSnljSksrcXZTbHpKVGxLOHEya1dxN0REOVFLTmhSZllBRldEcGhsY3NL?=
 =?utf-8?B?WkQzUFpMaUJyVDB4UGh1NnhlQ2RJaUdDSWE1YVltWE03TituamxPNW01TjZ0?=
 =?utf-8?Q?Bae4uecK6Nd2gM3b7S34?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c090WmdudW11Q2ZRdVplbDhrekxvT2F2Y1ZWc0NNaTFnSXZEZEhmMklxdE45?=
 =?utf-8?B?STV5OGxDNEpzbDRXY0ltS0RDTUFxQ0ZrNmRZcmlVU1JBT2NKeGw0ZCtHL3Ew?=
 =?utf-8?B?ZDhjMW5LZDlEczZNMXBBV2lnL0FWY20zSzJ3eFNOcG1RdXR6Z2E5MHFOMHB1?=
 =?utf-8?B?ekoyR2tmNUU3ZkdOTlo3dkgydERMVVBVWGRFMnl0WktBazR5bDAweVo0dlcy?=
 =?utf-8?B?R1MxcTZ0eDh6S3pVRU1zeHN0VVhVL0ErZ2gvMlhnYW5HUWV6Rm1YQVN2ZzNK?=
 =?utf-8?B?OWJWczBtWkhwNzQrWS9lZktIVS9uV1NHOWlPYzZsSkNMSmRaT2tObk93cUcx?=
 =?utf-8?B?NUlSSk00S2IxOFFPS1NzZGNSNXhvdEVqcGFkSnl5QWhvR0tpOUNqeC81U0U1?=
 =?utf-8?B?bFB0YUZCd0QzeHVMQ292aHQ4ZmEyS01sTHJhOFNJY0ZjRzY4eFR4eEt6MC9N?=
 =?utf-8?B?SHB0S3ZETElIYlB2Y0dEazZXbjE3Y0RCRTFkcThNR0NXNDFCcW9ESVZ5K1Zj?=
 =?utf-8?B?eUZ1UnUxRGxUNURnaVFsNFFraWM0Vmd0MlYyNGwrbWw2MDhVTEppQTBrYXZa?=
 =?utf-8?B?cGgzUTVibUFFMEQxK0NCeC9XYlNpZ3NBRWRjQWNhWWU5VS9mWUNBMDNWVnZv?=
 =?utf-8?B?UUQwSGR5b2pKZjArRFR4TXRFOTY1QWlZTXgyTVBtdExNQnRZR0tCZ3F5SkI5?=
 =?utf-8?B?Q3VIR05hYXdXd2hhdnJDdlZvemh4NWhPUGlkUUtPU1FhTS9yMFZIdkZseVc4?=
 =?utf-8?B?Sk1sRE8vVlBQcHJpUDM1cjJqUFh3cFk1UzF4SEt3aWtMVG94UVNBZi9oRkgv?=
 =?utf-8?B?Y0p2L1RNNHZiSjRFUlNVZjdGQnVsQVZqbWQxLzE3bGNTTmc1Q0h4eThWcGM3?=
 =?utf-8?B?L1l6a0ZIM3h3aFV4RU84RS9ycGo4MG5SWHVUV3pnU1g4d3pabXU3dWQ4UGZD?=
 =?utf-8?B?LzVkaWFkdldCTUJubnVtaXViTW1YYkFhaC9NYnN4OTJvKzdrdFZ1bU05K3dm?=
 =?utf-8?B?b0tqSUxPSkpWaU14dkFOZk1HYlorS3FCa2s2eDhLVm1YdGdVZ0VleUhkQTlP?=
 =?utf-8?B?T0R5TUMzbGZaWitEU2RsSFZnbG1xUUoyUUsyY3YrS2Uvc1N0RG4xek4wajVl?=
 =?utf-8?B?VmVONGI1cXVuYjZ6STdWRTVmejBOelJTSGh5T3N3RWdHbGNhSXlLNjZOSTRS?=
 =?utf-8?B?aDJRTDZVdUZKQm5mRE93c2ZPYk1xR0xtVWZEbnZHRDZ0WmxOK0p4TGpvejRP?=
 =?utf-8?B?cnhXdVZmM0dYSFA4Wm8xVlZ4Ly9IdDY1NHBKRFZoRlBZbHR1NGxmSXZkeGN3?=
 =?utf-8?B?Y29sN3lkUi9mL0o0Z2ZDZjB2ZE5qUm02VHM2R3lRQU1JWk5rNDBqQithalVW?=
 =?utf-8?B?eXd3dmlEejUzRVdueE1uai9IeTFaN1pIYitnM1pvRlJnd3k5VnBHZlY0Vmlr?=
 =?utf-8?B?Tmt5WEQxTVg0VUZsOEdLVVJrYjVZM2xlbFBuaHpyYWxiek93ZVU5V2pCS0Zk?=
 =?utf-8?B?YS8vRnZLRkNDYUx4dklzN2tLK0d4cTJ5eTduQU1WY3EyNkZLeWNWQVRTZU04?=
 =?utf-8?B?dmxwdW1jYXo0RTB3UEQyM0U5cVJnNFVBMFltQll4dEc2SW1wajV3LytWQUJM?=
 =?utf-8?B?VC8yVmhncHVTZGJnNDg2QzRSNXBPVXFSVmxscGVLOU5OVTNEMVE4NnFOTUdo?=
 =?utf-8?B?ZmpRcjd4NFBPSitVN3pxc1N6V21ROWgrd3BQaXBYVnVacEx4eTkvYnpOc0RK?=
 =?utf-8?B?MGJPOWhNdmFRcDl0ejUyQWxqcGV5OERwSXQreitWVWVVMzdvNTd4OXZIQjlM?=
 =?utf-8?B?Y043VEpyU0JkcjJRekJ1UXBURFJBMEtYQmI3U3NtQ3NzejN1WkZCc3hwNnU0?=
 =?utf-8?B?Ym1tQ0Z5TzhUNVh1eGtUUTlJUFg0S2Y2MDZxV0djN01HSVlzMjRBMy9Ydnp0?=
 =?utf-8?Q?i+HydeoM6Ys/Z0SlnsEWpPrkNwcFVVbi?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 65dd744f-3da0-4da1-4b35-08df67328c01
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 11:38:10.7267
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB6620

>
>
> On 12/31/26 14:13, Jiaming Fan wrote:
> >> vhost_net_busy_poll() disables and enables notifications on the paired
> >> virtqueue without checking that its ring can be used. When polling fro=
m
> >> the RX path it also reads the avail ring of the TX virtqueue.
> >>
> >> The ring addresses are only validated when a backend is set, so vhost =
can
> >> access a ring that is not in use or was never validated. A backend alo=
ne
> >> is not enough either: VHOST_SET_FEATURES can clear the ring addresses =
when
> >> VIRTIO_F_ACCESS_PLATFORM changes, and with an IOTLB the metadata has t=
o be
> >> prefetched first, as handle_rx() and handle_tx() do for their own ring=
.
> >>
> >> Leave the paired virtqueue alone in these cases and keep polling the
> >> active one.
> >>
> >> Found by Sashiko. Tested in QEMU, 30 runs each:
> >>
> >> - backend on one queue only, both directions: used->flags of the idle =
ring
> >>   is overwritten in all runs without this patch and in none with it
> >> - both backends set, ring addresses of the RX queue cleared by enablin=
g
> >>   VIRTIO_F_ACCESS_PLATFORM: GIOVA 0 is overwritten in all runs without
> >>   this patch and in none with it
> >>
> >> Busy polling of the active queue still works in all cases.
> >>
> >> Fixes: 030881372460 ("vhost_net: basic polling support")
> > I replied to v2 by mistake, the Cc: stable comment applies to v3 too:
> > https://lore.kernel.org/all/OS3PR01MB1025169B28D8DE0157E19E476E72FA@OS3=
PR01MB10251.jpnprd01.prod.outlook.com/
> You are right, but they still do backport when I dont Cc: stable, and
> when I did put that for once they told me its overkill, I am not exactly
> sure when to put it or not so...=20
I remembered that rst: `fix a real bug that bothers people`, this is a mem =
corruption by normal user setup with poll-us set

I think the "ethtool -G" example can be included in the commit message, so =
that maintainers can understand the reason for backport=E3=80=82
> Looks like some bots/automation handles
> it. But yeah I should still add it when it is an "important" fix so I
> can put that and resend after 24h if its not applied yet, thanks for
> reminding.
>
> Cheers.
>
> >> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>
> >> ---
> >> Changes in v3:
> >> - Also check vq_meta_prefetch() on the paired virtqueue, and do not re=
ad
> >>   its avail ring in either direction if it is not usable
> >>
> >>  drivers/vhost/net.c |   18 ++++++++++++++----
> >>  1 file changed, 14 insertions(+), 4 deletions(-)
> >>
> >> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> >> index 2adfe3678f..cc92391525 100644
> >> --- a/drivers/vhost/net.c
> >> +++ b/drivers/vhost/net.c
> >> @@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *=
net,
> >>  	unsigned long endtime;
> >>  	struct socket *sock;
> >>  	struct vhost_virtqueue *vq =3D poll_rx ? tvq : rvq;
> >> +	bool ring_ok;
> >> =20
> >>  	/* Try to hold the vq mutex of the paired virtqueue. We can't
> >>  	 * use mutex_lock() here since we could not guarantee a
> >> @@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net =
*net,
> >>  	if (!mutex_trylock(&vq->mutex))
> >>  		return;
> >> =20
> >> -	vhost_disable_notify(&net->dev, vq);
> >> +	/* The paired ring may have no backend, or its addresses may have be=
en
> >> +	 * invalidated. Only poll the active virtqueue then.
> >> +	 */
> >> +	ring_ok =3D vhost_vq_get_backend(vq) && vq_meta_prefetch(vq);
> >> +	if (ring_ok)
> >> +		vhost_disable_notify(&net->dev, vq);
> >>  	sock =3D vhost_vq_get_backend(rvq);
> >> =20
> >>  	busyloop_timeout =3D poll_rx ? rvq->busyloop_timeout:
> >> @@ -581,9 +587,10 @@ static void vhost_net_busy_poll(struct vhost_net =
*net,
> >>  			break;
> >>  		}
> >> =20
> >> -		if ((sock_has_rx_data(sock) &&
> >> +		if (((poll_rx || ring_ok) && sock_has_rx_data(sock) &&
> >>  		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
> >> -		    !vhost_vq_avail_empty(&net->dev, tvq))
> >> +		    ((!poll_rx || ring_ok) &&
> >> +		     !vhost_vq_avail_empty(&net->dev, tvq)))
> >>  			break;
> >> =20
> >>  		cpu_relax();
> >> @@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net=
 *net,
> >> =20
> >>  	migrate_enable();
> >> =20
> >> +	if (!ring_ok)
> >> +		goto out;
> >> +
> >>  	if (poll_rx || sock_has_rx_data(sock))
> >>  		vhost_net_busy_poll_try_queue(net, vq);
> >>  	else if (!poll_rx) /* On tx here, sock has no rx data. */
> >>  		vhost_enable_notify(&net->dev, rvq);
> >> -
> >> +out:
> >>  	mutex_unlock(&vq->mutex);
> >>  }
> >> =20
> >> --=20
> >> 2.43.0
> >>
>
>
