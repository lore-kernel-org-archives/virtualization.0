Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798716001;
	b=iMQD4lMbPeMVUaI/f0kMcoTMAmzdMUJ/nJRZ+XE8ww/OOVQ6qY7BhcBDitZsjEe6n7rX
	 MRvEmgaGbCxkDyQI1sRTjplkX5lTmgasbDLfervTdJMEIbTSmbhyj3yw9sa+w3Cne8s29
	 51QGkraPwrWFPk32POESsAEs9TirulBDoHbtEPOOlpgmLqp/cNBbAkt6wJtEQeqVILiw1
	 X4dA0sDZyOfIZ5H12JJGefcjW1azOB4LM0k8295w8682Ek4pQakDaSDZpHpIGdURPT9m3
	 wHZqTfV/jxkXSTgEntK8pjObcGyhtSuFRVEb2XZY043S5lglIQjQyo54v2IGQmHaqPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716001;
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
	bh=1OK46A0ZwPRQ+fMMX6Ay3K+Ra1PCpWrREU4XzCCpHV8=;
	b=jlULxZZBnj0V3GUk6SQdm3yp/jbgyWzd7YDBsy2uZn0/ub9G6n35MU/UfSs3G9YbICe6
	 qeKR6FeZEr8igXTYdiwrfElDXhtbLM8j55AtFrGYbet+s/UYVbLFlzNDDjCEUIbxHWFf1
	 W/Y8wbbow/85B/JPNABHBHweMqkk3+vp49EggfBZ049+uFJCRkCRGtYcxwKY9XMdTinKI
	 PlrB7zYmFoPkZCRKn3+EcW/L+mllb7zh082s+aaOPXxHNaqL2UwekMw85dcfHJcAwZY/i
	 N4WmYJDuuvVjXtsgKmUGMVGEPsvGRSQEF5pHiaIspgS6yn0u6ghR7yeG1CHOxkKdzWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=DUWMTWRm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.22
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010022.outbound.protection.outlook.com [52.103.66.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DD8606A688
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 11:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DD8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=DUWMTWRm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oYnDImGfzS0SCCjRsCmYt3RASwvpSr4qrM80kdYrUTjL+IJhTj0o+IaNdTwoWrK389OO31h7Y7Y6Ot57w3FOu+gJ+dyxcpdIczeVI4Ky/tPhmFtwomTJViVcpPI1wx/CFmFmC0354NPRD5ypB9DsvQLi1k3ACtfxZ73+PWXNdte3qMQ/vRu6VkpkSkdUluOxkNWrD3UBCk8tvd8t6XsOsf1JFNdChhtMXtPYpjXDpNe3zm6TuXif8WSzBfkuyFdvTmeSpNR0+PalmlNd7dTh3X/WgcyYxbwkCKDkeggTeK5JWDQZnOaxerXbM0j7gL8dxcndDAQqK1kAjr37RD+rXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1OK46A0ZwPRQ+fMMX6Ay3K+Ra1PCpWrREU4XzCCpHV8=;
 b=b2L5Cl7e6U4FcMAbo9urOvTraCNRUFSESAai9trIWFozvlpihQjlF7xlLxPH8rlMdEnfsmdTKswB5dCE9NEfR4NXeLxdXXAmYye+/VB3TMIAS6GAS/gQZeHAFuyQpqvRzQNAm4DZI8nzqEsnFmIZLdC/7yv52vWWugVXEH3JBfZT0KnfFZGRFWFxsLQVhjImhPHk8VglsYMLv5HFMECbmC7UB0KuYbik7xF6U8o5/752mfE9EaK9NjLdCueNQcujztCw1Z3MFd+kL0KBKmxn1Qv6oxzgw1BPJ87lZKTTPO77eipKi9YDI87BRpMMPce89EYx4sDN9YwfHVb1H7ZuOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1OK46A0ZwPRQ+fMMX6Ay3K+Ra1PCpWrREU4XzCCpHV8=;
 b=DUWMTWRmDCIUUMSmEU4fuK3FY975sgy8bipOypxZCgW/tNdCGRz2bVFCs//B4xbRy7QEa6BO9Mzh+vpyaZp5qI2c505rq6val+dt36NaiiYvwRnPGghseiWwxk1b+6vOfATd4raYdNmdi96V+aOuqjpdFlNeSTgiQaJ6dpAObtx1OTRHxJzP8x3eDVdQwgljEqvqFPKfC2FEtjbjnustHU+pflwIgh3fpTM9i/p+kpPWJ0606W3/cdN3yKJ9WshN678Catkdmu8SHyrT2plXTl7dXyBKvHsLUNRPpj6Z6kK61mDkTRfyKerCPfPDbX9ipzfARk1b3P0Ceu9584pJRQ==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYRPR01MB13967.jpnprd01.prod.outlook.com (2603:1096:405:21a::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 11:19:54 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0779.010; Thu, 31 Dec 2026
 11:19:54 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH net] virtio_net: reject unsupported adaptive RX coalescing
Message-ID:
 <OS3PR01MB10251895CADEF83FE7B4BD9F5E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Xiong Weimin" <xiongweimin@kylinos.cn>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"Xuan Zhuo" <xuanzhuo@linux.alibaba.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>, 
	<netdev@vger.kernel.org>, <virtualization@lists.linux.dev>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>
In-Reply-To: <20261231022335.1439685-1-xiongweimin@kylinos.cn>
References: <20261231022335.1439685-1-xiongweimin@kylinos.cn>
Date: Thu, 31 Dec 2026 11:19:49 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0046.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:8::17) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <2846e0a4-d17f-4f44-b184-5d03f86d3088@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYRPR01MB13967:EE_
X-MS-Office365-Filtering-Correlation-Id: 7133d45d-9250-43f3-472e-08df672ffe81
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|15080799012|8060799015|19110799012|24021099003|4140399003|25010399006|261223233016899003|41001999006|55001999006|25031999004|22091999003|24121999003|6090799003|5072599009|23021999003|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?bTdsWk93NGQ3dEtGNncwWDllS25tQXBJcERVVTdXQ1VZKzJxMHNjWldkazA3?=
 =?utf-8?B?TUM5YklwVEV0RWNnU2pJdUhpazBGVm1lS1h0T0FQSDIzY3ppVkJzLytPL2do?=
 =?utf-8?B?MnZjbVkvbXpReWxTYnhvL3hPaXNkTWxXYk5KTkQ5K0JQRWFDWnBWbkhYbGZo?=
 =?utf-8?B?QkMzQUZvbnArajBpM041bFNWQnZpcTBYVEMvT3A5TlZBNXlhS1RSUkhjZSt2?=
 =?utf-8?B?UzU2cWkrVnBGQ1dqK2RmNzZmQnFMV1FnMVF5Q2dMZW1QVko0RWNjcDE4QmdG?=
 =?utf-8?B?bm51OGY3YVlnOXVMVTlKK0hha2N5dHkxbDJ0YVVOczNpcmYzWGpkbkl2emJY?=
 =?utf-8?B?VG5JWVBaV2FTdjRCUDl6UkJlRlplMFlGZ3JaanZ4eFl0RHpnSXY5aGVKcGxp?=
 =?utf-8?B?dWVubzBBaHBsT1VBbDJmU3dNV3NLWmk1S05DRWg1aXhtRTh5Y1FoWWJDbmxK?=
 =?utf-8?B?TGNpb2NOR1d4N2E5NnhsNkpGTVJXeUticCtzREJ0VkhKS1c4NW9Ra1lIT0Fu?=
 =?utf-8?B?V2tzWlVWNG0xQzhCZU0waUt6bTZPZDlSSnh2TE52aE9IRTg1NjBmSFBiekhF?=
 =?utf-8?B?VFA4ZFlRT0llS0tKRUR4czI2UmYxaTZKZHRRWHBDY2VuRVlIK2lhVkpTTm5Y?=
 =?utf-8?B?V21rYk9hZXJSTk1pY0pHUWVDTkR4ZjZ1aCtZWi9PWWpkMGVqUi9ZY0haQWhL?=
 =?utf-8?B?TGY1ejhGVWNER083TGVjL2ZYZkFnbTAvYVJuYXJwK1ArYUNxc3lGV3FvejFT?=
 =?utf-8?B?SzhzTEUwMXgvNmdQV0Rjamk3YU81Y3NSbEluWjFCRmtHNGVTbDltOTRsYnlj?=
 =?utf-8?B?dDVSdUFmRWdJeGdqMENTeVFxR2lUbjljUWFnUkkrNE9kOTM3dlpRRVM3NjZU?=
 =?utf-8?B?c2pNK2RDb0VUMTlPQnNMYzZrcktVSGJ4UkJ4d25JcWJoeDl0TUh0ZUFOR2Nv?=
 =?utf-8?B?bkRqVDlzU2lNcHNHVUx0SFhCUUxheW0vWDNrR2hXWnk3NWRhL0lpbTJYd28v?=
 =?utf-8?B?ZzJHUVBQNnJ2R1hKanpBOEhiR3hnQ3dSZGpPYWpEVU5uVldsOGVwY3lmWmRl?=
 =?utf-8?B?RXFrRndjcjR5ZUd3U2I4dnhiRzVzUzRqYXZTNkFlRkF6VkkwZXhlMUw0R2pt?=
 =?utf-8?B?NjdweE14WWh2YnhYaE1NVjZvdE5HT2FEMFlyaldKRnNUa1hiRGRzY0t2ckxn?=
 =?utf-8?B?NWJLa0FRSWkwQkhsTnpQNjlnZjB2OHJqY0pVZW9aUFJZWldKVnd4WW1BMnpy?=
 =?utf-8?B?eWQ3RU1vUEtnZVg0bDljU1dCbmVpZlFJalFZM3VGODhRRlBxdFpKS3pBS2hT?=
 =?utf-8?B?N2lxUkxMV1p3ZUEwMk9BTlVoMFR6M3FlWXlJOENFQUwxaDduVDVCYzdYQ0ky?=
 =?utf-8?B?SHU5ajhWdzkvOGhqMktPUG16KzlQbnJOZ09VQXZIKzAxTUNLbUxVcUVWaHgw?=
 =?utf-8?B?am1tSTdtSDN5d1loblorajY0TFZtZHc5T1BtT1ZCdi9QcVRXYm9TL0dvbTBz?=
 =?utf-8?Q?O2FGjCLHnevfUX2YeSmi8ASGEPY?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R0QzbmxDbWtYdUpoT01pM2ZRT080MCt6L3ZvQ2FDZEVSaXRpSktibm03bS9i?=
 =?utf-8?B?SnBSdkZQTS9BQjVvbGZ4bjI2TkVJbDIrYzVHbzBlOFFHczBoc2ZoOFVCZFJI?=
 =?utf-8?B?U21tTHNhc3FoMFNOY2EyU09zcVBBN0hhUVdxS3lleHUwNGxqWjFZNFR1MkR5?=
 =?utf-8?B?QnJsZE5aZ2pOek9lYy9vYzhaUXl0d1ZwYWpBcGVDb3NHL2t6eVNqUjVPbFhy?=
 =?utf-8?B?a1FlRm1POUMzMmJudEt6QXpwcUd1cWwvWXdFeDZQYTBKb3dnMStYU0c5WUlX?=
 =?utf-8?B?ai90aE5aeHFueEEyZ1RZYWhlTXphMHFENTA0QlVidk16eFY1eGVqL1ArcVMz?=
 =?utf-8?B?bFlUTHB2ZGRLbTBxSytZb0IwMUQyU1A3RGZMN0RGeVpTOUdZVk9XUjlzS01L?=
 =?utf-8?B?eHRhZnFhcVJjM01kdXREUEtGV25mQnFSMjgzUFpLUndmRnZXMWZSUVFDZmhk?=
 =?utf-8?B?MWhIRGRNbGtsZ0lMMUlHSW5RYVJjUTF2UVRwN05IcEgvWlJHa0ZVaG13ZVNL?=
 =?utf-8?B?NjRLUTUvMC9ha3RnWXVpajkvamVFZGdCb2Z3VEdKc29kWWxsa1RwcE4xbkhR?=
 =?utf-8?B?SG8vQm1ueldINGFKY2tyUE1VK3UxcXQvQkNBR090VXBqUEZzaHZBU3AwV29S?=
 =?utf-8?B?RkFNaHdLNVl3eis3MTcvMVBCWFhKbWNubXhQNU1FWmIxTXcrY3JYVTE5aVBy?=
 =?utf-8?B?RWFXYWZkT0owQzF0SE9IdU9VWHlVWHRsc2pHN2RrM0VjYkpSS0hGZkd0THlK?=
 =?utf-8?B?ZnNhdnZ5L3hMaU13RnVUTnM2TVQwelZFNWdFQVFySkpXUjJLNCs3TmtQWDZw?=
 =?utf-8?B?S29KaC9yR3pqN3l1aUtRTVhnVEFzcFdHQUFsR25FYTdVRFh0NGJTWEVMak1U?=
 =?utf-8?B?U25YTnc5RGtJd3JnNmhTc3dETmxKM0xXazhkYUdremtHQnVQQmlNbFY1U0pO?=
 =?utf-8?B?Rld1ZWRqK2c4allwRjNIcVRWQVhEdzJUcTVrMWNvMzdaWFpPMmxFNzZiNmd0?=
 =?utf-8?B?aCtKeURSTUlxWGxYSUEvUG5yTjNFa2FMVUkxNWZ5bm9QRHE2eENSQVRhSVpW?=
 =?utf-8?B?RW1nWTh4VGdsckhzd3gzeXo1amdGa3U0WUk1dGZlRG9sNzJoanVMY1JPUmN2?=
 =?utf-8?B?Ymd3eWpoNExJWHc5SXRxdnMvMHN2SWFwQmZpU0RQSURlVG1qTmxMellzYi94?=
 =?utf-8?B?MHN5MGZQSFYyUy80VWw5TnlValp6bmZoVDZUdi9PaUFUbTc5USszM29sd2wv?=
 =?utf-8?B?NmFManpDVXpQem9BMXZFQkZuTjVwRUZIRWtmbTYvTWlIK0lRVyt0RTNKRGo3?=
 =?utf-8?B?dG05SkZkckh0MkZMOVNGaWdGMktrdlphcFFPMmpGUHdNY3c0UXkvYUxRZkx2?=
 =?utf-8?B?SXBNT2lYZzNUV0lnSThrNGhwZEtDVTAxNTBWV3JtRXZ1ZlRZdXFML1FjMWxI?=
 =?utf-8?B?bEIzcXdUY2kxaDREOWp5YzRyN3c4aStmL1ZxMU1YazM2ZXlSZlQ4TytDbHRW?=
 =?utf-8?B?RnhDWWNKWkhpdDZUa1FSS2Y5S1dQZ0dHTVRTUFVNTUIvTFp6WnlhQnVSdEt5?=
 =?utf-8?B?WlJCV1BZRTlFUXIya25jdHlwMEdEbnNUalVSaGVITy9RUkUxMnJqK0FSREd2?=
 =?utf-8?B?bDBXZ1ZUY2x5V2pONzJhK1I2YU1jeWJNVW9kbGNmRUE2TU9hZEFyY2JQdkFj?=
 =?utf-8?B?enNST3lDbDhqUUNiZU53WUNnZU9JUUI0THIwejlyMXc0QjEyVXFhSjROTFNF?=
 =?utf-8?B?ZXMxYm52V3VvV2ZIRW9TZExMZzkxVkd1MlFVRlE5eDNONFM1SXNGZnZaTGtp?=
 =?utf-8?B?U1NwamdNV09XbXBVU1h6cnEwR0lQK1B5eVNVUlhiVDMyNkw3cVdQV2tWUm4y?=
 =?utf-8?B?RlEyWkczYmpJNlQxWmNiZ3ExOFUrSTEzQjUxUGxVMzV0dk55RHJjVTdUZDJj?=
 =?utf-8?Q?bS/X2Tt3fOSnONVWGCYvkQ+PBT0tRbf4?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 7133d45d-9250-43f3-472e-08df672ffe81
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 11:19:54.2541
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB13967

> On a vdpasim_net device, ethtool -C eth0 adaptive-rx on succeeds
> but ethtool -c eth0 still reports Adaptive RX as off. The same
> happens when setting adaptive RX on an individual queue.
>
> Both setters use virtnet_coal_params_supported() when the
> corresponding notification coalescing feature was not negotiated.
> Reject adaptive RX in that fallback with -EOPNOTSUPP.
>
> In a QEMU guest with vdpasim_net, both requests now report
> "Operation not supported", and adaptive-rx off still succeeds.
>
> Fixes: 6208799553a8 ("virtio-net: support rx netdim")
>
> Signed-off-by: Xiong Weimin <xiongweimin@kylinos.cn>
> ---
>  drivers/net/virtio_net.c | 3 ++-
If this is for net, please also Cc the netdev maintainers, e.g. Jakub, othe=
rwise it might get missed.

And I remember that the net subsystem needs the commit message to say how t=
he issue was discovered.
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3159638d6870227bae887f005c4a2d34fd..ffba54f9e51ff4491c9bb4b84=
f282d796028c1e1 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -5432,7 +5432,8 @@ static int virtnet_coal_params_supported(struct eth=
tool_coalesce *ec)
>  	/* usecs coalescing is supported only if VIRTIO_NET_F_NOTF_COAL
>  	 * or VIRTIO_NET_F_VQ_NOTF_COAL feature is negotiated.
>  	 */
> -	if (ec->rx_coalesce_usecs || ec->tx_coalesce_usecs)
> +	if (ec->rx_coalesce_usecs || ec->tx_coalesce_usecs ||
> +	    ec->use_adaptive_rx_coalesce)
>  		return -EOPNOTSUPP;
> =20
>  	if (ec->tx_max_coalesced_frames > 1 ||
>
