Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797416222;
	b=IIIyRHqFHqUu2L5Td1X+JaDnCBrVjjXzHk0FjNP9/lo0eh4ZS3/S3paUkK1aitKrWz6z
	 4zPHHbClqPJaoMSXjtrn6fmCvaeN+6D9l4Y5/qrEtSkUSEhAULB6UNaiP+wQd4x34vb3A
	 Q9to25pT31mKCTAFv9lIG81MoIzWM7QWeBOP5pUkFC4N1r3v2Rrrt3V/50/edi9rQk89c
	 05Xe4iSoXqbKVnKVyWgVyUtkN/QaBp+fvg+BO4Nsnu0jCtXyswTC/x0M6Vb4JAKlh2vzy
	 jyJNCk9xxKacFosRF+/v8LaQrL07FVmpvTfrIB4aVW19vMmcQVZksdjQBvcdrxPxlPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416222;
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
	bh=sQtowwiKuFfyH8V/QGzN+toS0OCVWqxDLrh6r5S1te8=;
	b=aihYF468t9lN5tAmyzZIpDxrzrgz0/OKZ1hXSUxaLRU2bMjagc8kxFyjA51Xhzxvptea
	 cRgYHkIFyHSFWRnF7Sb5/5XGYF9c51L9USBFxlo9l2vCbHdkYXaz0Opy9H7/2Yc1n0SYI
	 x9NzBHWLg7tuwNadNbZVm4uQud/lKvhvG8D1FQNxCAXQzmRZXMJpk7dTwoYWwWSsQVHAq
	 cGoZtFy+vF255I/a+BmeEEENWmAWbyVArs/VxB9JDRSoFJnBKC/bM9xn9jq7+fsWj1jhX
	 h1T5cudazvzr2V3JJHmY7z/dmvX1zMkscMvQn0JFTH+ellT3EBYbHc0+zUdFsDzaP9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="MNdY/HFj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.0
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010000.outbound.protection.outlook.com [52.103.66.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFF8606A338;
	Wed, 16 Dec 2026 10:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCFF8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=MNdY/HFj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VaMLrnHSt2/UVr65wJ5gJiwInOXKXkZsOMEfFiD0b9incAWQb+bfwsu8P/PgOaynO8mpyKR9ek/oRFEbkNEw0MhsnWyGBci4UyWolellXr5x2YAPVt8txCQa+eKdixfjKAy2JhaCB0nGZOJ7xF69FcvGCx4ex0vu3MIaoUiG2jW695mKxaHwcqpMHnTpQESYTmQvXO6yEwifzNYpBCoD2UFzplfIjIqKhZFVUAWh2eWC6gSwAUeeNLvCbMiKk3LFqEzZiomMfoXQL8+ddrlY4qft6K/rZDWOPpNR7fzP+KyI/n0OCvdsmL41HOavFZ8xiIQxFQapf/q4aB8m25IkYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sQtowwiKuFfyH8V/QGzN+toS0OCVWqxDLrh6r5S1te8=;
 b=OJJsCdy5FQSn53JLrmnkZL3pO3qlKJ3yMzG6piYHKYOmAEXCE1NKGQP+9fu255XPbMCvVMd6Vd0M2DvbSuX1suLZqCVl7CFHMxrSeEtoBbA5AETFi5c341neclx2/wyucsnfpZHarXzgDmuc60wLqg21d7W+PScSFcbqXkaI9U8of7fI/Ip+u7bX2mU4x0oasDnSUvEHRfcmb8SVaF7SGmS0Kg59Ez6HcY/PSfEfG+hkFUdh435xY4e3XwbLUDkOzzeTLDzgJgTLrJLgJxPi33hjLj8V35MpdYlLeIiz2Il5DppKnaBSbGoB31qrmFAxynq/8T0Ty+fUSGC6Uh3WRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sQtowwiKuFfyH8V/QGzN+toS0OCVWqxDLrh6r5S1te8=;
 b=MNdY/HFjjIL/U+rwP6IVX/6uNreZBRiSYYLYYGX89JRPHDzrI9N/QLDpGINhAAMxKmaHSKaY0vpIIbvjRtt9GSN4bAhzZD2PsJyFi1d9S/E2o3kfpTehMSi7Cp25Fv2gMr/orVk+tjTO1gOS0NdJ/Cz9gyGCZIWpx4yMTSDMKKdeCULJiqnVGSoDWHCGmgbB4Kr3wc2KiA9jpOtGwvpofu8y2oi7NSyKZmwp7eH5ZrgAB6Pw9wYUwvTYDZQ3h444hrMRGs+nrtF47ixqu7YdMeiVl8O4AeVGns62kmDJovfH2EOuWZWbMEpB8qJp/95O3DiFOCVkO7jgNTf4odVmEA==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OS3PR01MB9383.jpnprd01.prod.outlook.com (2603:1096:604:1cf::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 10:16:57 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 10:16:57 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH] 9p/trans_virtio: set up the channel before finding the virtqueue
Message-ID:
 <OS3PR01MB10251546B1C99CD0CC660BFC6E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <oss.patchbox@gmail.com>
Cc: <ericvh@kernel.org>, <lucho@ionkov.net>, 
	<asmadeus@codewreck.org>, <linux_oss@crudebyte.com>, 
	<v9fs@lists.linux.dev>, <virtualization@lists.linux.dev>, 
	<linux-kernel@vger.kernel.org>
In-Reply-To: <20261215182251.3099912-1-oss.patchbox@gmail.com>
References: <20261215182251.3099912-1-oss.patchbox@gmail.com>
Date: Wed, 16 Dec 2026 10:16:53 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SEWP216CA0128.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c0::12) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <7940afc1-d55d-44ef-892e-d7602044d02d@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OS3PR01MB9383:EE_
X-MS-Office365-Filtering-Correlation-Id: c2999e03-804d-45fe-941b-08df5b5db6e8
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|55001999006|24021099003|25010399006|4140399003|41001999006|24121999003|22091999003|25031999004|19110799012|5072599009|16041099003|6090799003|8060799015|15080799012|23021999003|12091999003|40105399003|53005399003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?dGhuUXNkbXppRVM3cUowNHJITFFNYmFVNjB3a2VjcE9jeUFOdVZ3ZmpFWWRp?=
 =?utf-8?B?K0xGUGxNOWhFS3dDdUo0bldtQmpXdEJSRGljTGZ1VHhLTG9wa0F5b3JpVVpa?=
 =?utf-8?B?M05IMmRwckVIbU5yTDhzd25QS0JGRXoxVDRMdkdmd2ZDdHNBSU5LY0c4dlV5?=
 =?utf-8?B?aTZoUWNSM2hseHhJNmFUUmh0blhISXgvdWdQK3dVTU1UeFZsTGNIYjVyT1ZI?=
 =?utf-8?B?THVOQzlNcGtWN1V4cTcyZ1hPbkdMS01zVTNKOHQ2YVJ1UGltZmFucWFqVC85?=
 =?utf-8?B?dGJuSTgrOUJtaERvZWhQWFFNckZ2SStEQjhEUE1OY1VwSjNibzV6RmRUNzNT?=
 =?utf-8?B?RzhwZjNUcVVIRXVVci85QWVDVlVFWEdrS215eDlTN3NRVUM3Znk4WHZvK2Yz?=
 =?utf-8?B?cHVQZm9PQXNPM08weXBvb1hmcW1JeXFqTUowLzVXK2VqZkxzZVhpWkk0QlE2?=
 =?utf-8?B?dloyb2dRUHpDelZLRTlydXFWaUFBWWpQOXJ5K2t1ZmRRTEFjUFliVkNYSTZF?=
 =?utf-8?B?R1pDT3JTMTJIcVJpVGxybTAyTSs1TkFDVXF2c01hT0o3dDNPUWxxSFpGaUsy?=
 =?utf-8?B?L004dlREbnFXVkYweEVYR0swNmpZV25SMUF0RGZqNENzS3BZeDQrL2tHMk00?=
 =?utf-8?B?dHVrNU1nQ0dTazFaenBGeXAxMTZQN09jL2QrZmlmSXJCSHV0anhjTThNNWgv?=
 =?utf-8?B?eDRWTTBkMWVjSEZvWE15cDA1M2ovQVVzaDdHVmkxTnRPcGQ2eW1BS0R1R3Jz?=
 =?utf-8?B?bzd6cFlxUmpQdktENjFNUS85azJQS2Y0STgrdFpMTCtRN1laSStkZkZyM0Ra?=
 =?utf-8?B?UnR0NmlrNG5OWWVjSkJVWUpBYVNpelpvaC9QdXluZ3pDRFFCVGF2L3gwUFJ3?=
 =?utf-8?B?U3lja0VDeVdaQ0xzOS9SZVh3MlhtNHJWK1JyM1VsVkpBVTBvTUhBelp0Y3Fz?=
 =?utf-8?B?QmppUkJ4K0RoSHBGditJRlZDVlI5Ylk5eVcyUk1zRHZwUGM4eHYya1Z4ZXp4?=
 =?utf-8?B?K3dCZkpHYk52dEtHa0xwV3BQVXlhZ09WSmVtNmVsRGVQci9iR0NxUFFmUzha?=
 =?utf-8?B?OGY1ejVCV0pUNjk1ZHZ2aW8rTGt2dTlWK0Y1WnpmTXFrT2htM0k4R1B0STAz?=
 =?utf-8?B?eXpLbFNHcGZlNGVnaVNERlJOekowUjdrc3VTNU9ORmVvTXREcTNvU0xublU4?=
 =?utf-8?B?TjNSYTlMY0xFRkh2T0l4VEhaNVQ3K1JLYTlwRis2dHJmRFFtNTlmVnFuWmtL?=
 =?utf-8?B?NTlSRTdMZFVwMDVNM0pkWnl4U2VKdUNmV3lIdXNoS0xwQzNmS2g5NHEybGVB?=
 =?utf-8?B?R0w0MnU0OGp5MW5Pc25LNU9NT0dHSU5OazJDNjJLOUtCYzZtR0Z5c0pvTjli?=
 =?utf-8?B?T0R2S2tXZXZOb05ia2VlNG03aGVpYkp4MEFtUjlnczJETjc3U3dVd1pONmQ3?=
 =?utf-8?B?cytkTGptVS96ejBQNTJtVTFqUlRtRzI1c3YzYk8zOTNrVklOaFlOdE12UUJE?=
 =?utf-8?B?ZkhYWjhLZTFzb2N3YnN0a3ZVNFlXSmFGMGhMeWN4bVhqcitnS0t3NHRpQXR1?=
 =?utf-8?Q?ZWBR10actqJ2vt2Ahpv/z7B5fmJd5QKiTtmv2a6Rim/mxu?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OG5SaEZnTTlPQmVKN1VxS0U0UmdBbTJaYUZsZ0ZXTHhSOE9sM3hnSDZMR1g2?=
 =?utf-8?B?WUttSHdSRWc1UEszK1JyZXBFdXZOaG41ZnhPZkd4dHU4RGtabTYycndrRGpt?=
 =?utf-8?B?OEZoakcyTnFnMC95YVo2cXo3Nk5ZVlRFWmNZQThLcm9pdWlzbXdDbEhJSXVF?=
 =?utf-8?B?NklXNU4wazQ1YXRiOEhmcE9HV2NYVDdxQmMrNnBUQTlnSnBXaWp6V2gveGFj?=
 =?utf-8?B?bXNMcjQwdGlGeEp2djNQTGZXQ1N0bG5ZaHc3ZzVRUElaYm9GRTdtYmRLUHFG?=
 =?utf-8?B?ZmVJd0RROE1qeWZ1NGVYcEZGQlk3TG12MEJsV1VJV3lrWlAzbTdPdjJURGEr?=
 =?utf-8?B?MHdSVlozSXpXbWVLR0dIdzlDTUVmdC9kZnBIVTNqbW95bFM3SEp1YkRoa0Mw?=
 =?utf-8?B?VVdHZEhGZ00rNEhqZ1crYWpzVDR6YXhSdEZ6RW5PVW5jMjdYajU5UDNZb1NB?=
 =?utf-8?B?YXdiMUZHa1lucDQzc3h5Nk8vaXlwMmFCN1VTR2VJaWhSYm1GRm5oVkhjaCtM?=
 =?utf-8?B?a3JITlNGRUtodStodWdIZzZQamw3Q0FjTHN0MC9tcU1sS1I2MnFGOGpLT3ho?=
 =?utf-8?B?OTVkZG1Td2RNdGtCRG82cGpWTWhpejkvanBkZStBdVd1My9KcHh5ZzBCbnZH?=
 =?utf-8?B?czlsbkpHMjRLKzd6ZE9sMjN4dm55dThwWFBBczVBOTQrN3pZNFFMTHBtUE45?=
 =?utf-8?B?VzZmVTBqYjREdSt0dGMzOFh0ZXV5MjF4Mlp6MkFESmpOVUNBdDdxelRySDhP?=
 =?utf-8?B?WWpBcXZjTXBiaWhocUpmWkZTRlhVcjJacW80alZBUGpYei80Q1J6YzZnRTVD?=
 =?utf-8?B?TXJNZDU4bWxvUzcycVVmeWNpUnM1cVFUNWVaY0tDM1R4K201Vm1WTW5kNnhK?=
 =?utf-8?B?bjRLRTZ0Slo1QlRsbFRQZHhDdmc5Z3RXTWt6UHV6SHlGY1dXQ1RmN0ZjbGha?=
 =?utf-8?B?UWpsYlNiL1N5MEo4MmZldnJvaGhHRjdIZWxGSnRnSm0vQVpGdjZEMnFzZ2FF?=
 =?utf-8?B?ZERvRGpLanJ3eXJLemFNSFRLcGw5d1lHNXV1WHhpYkx3Y0R0ZE9TOHlRK3lk?=
 =?utf-8?B?MG54a005OHZBUjN2aG1MeFFUNTRJOTQxUXcrNFVudlVTRnBCVE95dlhoVnVW?=
 =?utf-8?B?OE1mLzB3YXovQXF3TW8yT0IrTGY3YlVnR3gyRFlVOVdwK3FTVFUxMGZrMDdV?=
 =?utf-8?B?UElkcGpPNHowQUNUS2w0WCtLOXBUVkhVMzZsWG1TYnhxa1kranM1YzBXcnJG?=
 =?utf-8?B?SWgxZzVtYVM4MEI2L2RYTTZKajcvalBMZ2s0aW9qTG5jczFJUUVGUHNhMHJJ?=
 =?utf-8?B?SFkvWEExVHNCcUpsTFRWN2RlWm9wMURlOVo5UEZ3bDFHZWdaWTZxV1dPS1Yw?=
 =?utf-8?B?Z3QyYnhGTkg2VVdHM0RaaUIwZ0NHTU5ySnJqaDlqV21Fa2U2dmo3alBNUDYw?=
 =?utf-8?B?dklYZVdnQzdZMXVwUnJaR2JhTlFIa0crLzNGQklNSmRPREpzV1lOZVpIWXRt?=
 =?utf-8?B?OGtlcnRpUzZBdXpjMTlLdFVOaTludG5PSWhib1FqYWNYUHlIcUhVTTI1SGdO?=
 =?utf-8?B?MTZFcnVJQXpkdnF1c2FVdm9KRTE4WmpxZklCalI3LzhQWHdsYWtNQkFjYzZ2?=
 =?utf-8?B?UThmNmw4UzQ1VGdNcmlGTjVVcjlkTzN0MmxPajkzQWZiSzl0UnJNU2sya3BY?=
 =?utf-8?B?VlRkbkRNRzd2SzdOY2cxMnJmZnFRRVZmQkp6RjNDa09kMG5rbWdtWTY3Sjdv?=
 =?utf-8?B?cGxlN0dleXNCVUU0QWlDSW9mWHUvQVJwaU9OSzJiMU9ma3ltM2MzTklHVHlL?=
 =?utf-8?B?N203NXByRGlCM3JuREtnMmVsSXA0ajhDekZrUVcwS3FoZ0tyMk1FVXZkalE3?=
 =?utf-8?Q?JoEkqllFi6Ppr?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: c2999e03-804d-45fe-941b-08df5b5db6e8
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:16:57.0540
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9383

> p9_virtio_probe() sets vdev->priv and initializes chan->lock only after
> virtio_find_single_vq() returns, but the virtqueue is live as soon as it
> is found.  A device that sends a used notification that early (the spec
> forbids it before DRIVER_OK) makes req_done() take a NULL channel from
> vdev->priv, or take a lock that was never initialized.
why are we fixing a spec violation in each driver?
> Set both up before finding the virtqueue, and let req_done() use the
> virtqueue it is given, since chan->vq is not set yet at that point.
>
> Fixes: e2735b772032 ("9p: block-based virtio client")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> An LLM helped me write and run this reproduction test.
>
> Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM guest with on=
e
> vCPU and virtio-9p-pci. A test-only QEMU change posts a used entry and
> raises the queue interrupt as soon as the driver enables the queue.
> Without this patch the guest crashes in probe (3/3):
>
>   BUG: KASAN: null-ptr-deref in _raw_spin_lock_irqsave+0x82/0xf0
>   Write of size 4 at addr 0000000000000004 by task swapper/0/1
>    req_done+0xd0/0x2a0
>    vring_interrupt+0x204/0x560
>    ...
>    vp_modern_find_vqs+0x7f/0xd0
>    p9_virtio_probe+0x1c4/0xab0
>
> With it, the driver logs "requests:id 0 is not a head!" and the guest
> keeps running (3/3). Without the QEMU change, both kernels boot and mount
> the share. This is independent of my "9p/trans_virtio: reset device
> before deleting virtqueue on probe failure" from 2026-12-03; the two
> apply in either order.
>
>  net/9p/trans_virtio.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
> index 9fa63e3ebf67..0a241722cd8e 100644
> --- a/net/9p/trans_virtio.c
> +++ b/net/9p/trans_virtio.c
> @@ -136,7 +136,7 @@ static void req_done(struct virtqueue *vq)
>  	p9_debug(P9_DEBUG_TRANS, ": request done\n");
>=20
>  	spin_lock_irqsave(&chan->lock, flags);
> -	while ((req =3D virtqueue_get_buf(chan->vq, &len)) !=3D NULL) {
> +	while ((req =3D virtqueue_get_buf(vq, &len)) !=3D NULL) {
>  		if (!chan->ring_bufs_avail) {
>  			chan->ring_bufs_avail =3D 1;
>  			need_wakeup =3D true;
> @@ -614,6 +614,8 @@ static int p9_virtio_probe(struct virtio_device *vdev=
)
>  	}
>=20
>  	chan->vdev =3D vdev;
> +	vdev->priv =3D chan;
> +	spin_lock_init(&chan->lock);
>=20
>  	/* We expect one virtqueue, for requests. */
>  	chan->vq =3D virtio_find_single_vq(vdev, req_done, "requests");
> @@ -621,8 +623,6 @@ static int p9_virtio_probe(struct virtio_device *vdev=
)
>  		err =3D PTR_ERR(chan->vq);
>  		goto out_free_chan;
>  	}
> -	chan->vq->vdev->priv =3D chan;
> -	spin_lock_init(&chan->lock);
>=20
>  	sg_init_table(chan->sg, VIRTQUEUE_NUM);
>=20
>
> base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
> --
> 2.56.1
>
>
