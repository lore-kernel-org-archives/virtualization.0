Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798495659;
	b=uDgWF1QAgh5r0YJ8/93coOkndd/Z2IvK1Wefq35aQXhPbBZjTv9e4TrPRJ50YcySJ/As
	 2UjVFnBX7XXdi41IOPBYjhmstz6q9ui1GG6a2jfnTOusq/t2t6u8BwpB3eGuazbJck76D
	 YgWGgdcS86N2F3xPsH3Xri8lnELEPaYMg1PiQVXeAH/ot6JzXcQdySzbgYZv2dHbMoz0p
	 RtkOx8aBjewbvZgm7BzXyYuxvc48742SZeMAzI2MpTzrDhcDl1sPFasthubIZgMzl5vNN
	 pNXGEzbYgfH7ao/uoCKLex/33fFiL25L3PdVZSL8dD4YlUUfvEOk5W3eM67W5bA6Ebw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495659;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=FuXZw3BfK4lGHz9XV0diKFfkZ43/svvS9N+AsPXzFP0=;
	b=BzpBoXfSLtcwjc3UgDrRiiqZyg9NK4EM5m5BBbqaYVGQ1ghAY0ZHv6vN9IXY+FnvONXL
	 zq+VCz+aPpEHzkLkGjWiBYIzu/jm0npVW9ZJTYmu3kqzbAXjnCT+LMKODQnDLTs1PeH1d
	 TzcMHibch+PgtdAB7NNOYC8tPRdmGjJ3bW++j2zRwQwqU2PKguMTyxg9yquoQDkKLER7F
	 yi16RnaosHLEr6EieMAr4u5oeJl1MdJMYbFcD/pLYdE+qXkHFa2xafECclUnFQu9Jx6LW
	 g2WBZSeOgouZepYsJO9eauNq59IebZh90RsIWbi4xfGIxa7dseT9+Cxs2OLwfso7LEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZPHpLG6I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.23
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013023.outbound.protection.outlook.com [40.93.196.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1E1606A682
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 22:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB1E1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZPHpLG6I
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pos3Wl13qsY1vGlS2fbP/zuymmaG+a292yTZkGU6NhH3bMAnqGRaqy7dIDzUn/qrO/H6pDhAF1li6v/Hz+z73LOpuC68uzZUnuHGzL25Ck/R6pssGEmTYZTTZ3Z1vrMh1HXe7yo6UeBKBkuC8+LU7f7z8w2FpKXn7V9bXjzLTxY+OkLZUs0q2MlP6otSfzXpofVvSnjMvaw9f56XsAVSZ1WZf20FxNdXs2CbJtFfcPRCPOzDuoxlhBmjK0PCS7cWQvvVcAx0uRveprWYMkQKoiMPSq27n88IJl7xJpdR66n4FVL7sYDsT3hb3FfHQj7Y+pIMcobgUFpTlX/L+pwREg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FuXZw3BfK4lGHz9XV0diKFfkZ43/svvS9N+AsPXzFP0=;
 b=XQAHpLYK1d0sxS7Cag3ru+MTbhSDQCEnYnU5g0N94qS90YZqFLSw3dQMWa4CHK8NiUM3GuECNGEWOgJhg8ZPal/bWfNnRD9VbSssipXCpHh9i1eAm5NxuTbvhq3r6Kmj8kP5DmtGRMM2Wcd3VC4e01hDqo1tyLOReA50t6fytaQbfP60WksGbrT/MHm8HZVGBvHK4GS9tH5QhQ0YAdkmee0M15Ys7z8FpGrS93wU6WlXNWOSmqhMjeQR7o9fUxmC/It5o5o6fBF4BtmTPhqGbfXivOqKXK564TFQ9qFba+IPWFpaaRQ2tUc+lrtKKwILozYB6tMtFq0vz7v+n+X5AA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FuXZw3BfK4lGHz9XV0diKFfkZ43/svvS9N+AsPXzFP0=;
 b=ZPHpLG6IA2n9A/+jK9f++x7fWoyLLjHhvrtUdibChVtOe8g2jPkFnvh9IKvMpPMmyfL0/z/jPtsY5iqG7XFpF95Eopwm9I4/MbcY0SUpHG5mWmoSIG2/DHLM9UgCsn0rbotTES4x+hSE7rV3FhtwZ+9fsN3586j3LvnU2gN1aFIaHNTgS9cXLTjZhhrQ9buy3dK4bVCcF/KFVima2D4MTMzGuWZv1v+/XDeAK6ay12XHqhgLSd8LKL4mhpHNTjF0oiCVzkz7W2vDNIvneBSGTjEqSE6JSqT2DNY8FNkosBNTFiI0WDRxSReaEDFScI9//EWq4jSN+Wcd5FXullZqQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5705.namprd12.prod.outlook.com (2603:10b6:208:384::5)
 by CH0PR12MB8530.namprd12.prod.outlook.com (2603:10b6:610:188::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 22:07:30 +0000
Received: from BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4]) by BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4%7]) with mapi id 15.21.0755.011; Mon, 28 Dec 2026
 22:07:30 +0000
Date: Mon, 28 Dec 2026 17:07:28 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Alessio Maroni <alessiomaroni0@gmail.com>
Cc: linux-kernel@vger.kernel.org, virtualization@lists.linux.dev,
	yury.norov@gmail.com, akpm@linux-foundation.org, david@kernel.org,
	mst@redhat.com, jasowang@redhat.com, eperezma@redhat.com
Subject: Re: [PATCH v6 1/2] bitmap: add bitmap_empty_from() and
 bitmap_full_from()
Message-ID: <azLdoLYHq8BoGLP_@yury>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEF7hrFMYMV1ATnzKHsAiqiexZJ4gKcOgSatb3jm9SN4DUbYrw@mail.gmail.com>
X-ClientProxiedBy: BL0PR02CA0028.namprd02.prod.outlook.com
 (2603:10b6:208:51::40) To BL1PR12MB5705.namprd12.prod.outlook.com
 (2603:10b6:208:384::5)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5705:EE_|CH0PR12MB8530:EE_
X-MS-Office365-Filtering-Correlation-Id: ee59c550-3a62-49b7-16a6-08df652ef750
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|261223233116899003|376014|1800799024|10070799003|11063799006|56012099006|6133799003|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261009223327099003|261009221727099003|261009220027099003|261026140227099003|261009221227099003|261009223027099003|261022105027099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	uiCLPYXkdiIsWWnmku+R2QWGWTFEgfmBNBbw90ktmQVfG/Bh8/YuRglxEhsoaXLR8Eudigny24Fg6YC3Ru9j6nf25MAClrqrn9ZlreE8wYqqxC4xNlaI/5OFlsPvJJp9fWQcicT1nSyQWB7XD8b7VITs5cmfw0lwqOKWb1yltLyJ9oV7w5xJfIiCVRjRRGKyad/Es4pnQzsffFZUjIkqXKMmqbz1AXqaVEZg89L6inWFjAGOkOa/pccc/YM6kUeYvWnpPdXuMPahyxv8ganhvlD33B3dTiZI5dxQuBC1yZgsmzv2lFtgn0NifJUhol02OnyAd0eHJ6Ygjg6RMln2eRxk0Ub1ewIFiHOCV733WwBY/bQMNWQZ6fVRmUOcKA1RE4bxvrdqjImlwbALexFJuZzTOIafWjfHeL1NpexLz57q5XpLFgaIVL7MztXG5Fhx6eCe7AEOZWLgKjhRwbOB8AlaMBGAybnxSPpqx0f66nME/HIHSDQ2u70hoI3opOqm0v/o/7QNTcIWBo+tIri9zbxGp1/nxa+fxTSsvVXInJBIb2RcwkW+IT1IXiF+NcjtqaJmQ/9tjcWXWDnrg5i6lBt1k+ZJHvymECBAmuo8U9TZlKaP8XF8onhV9XUoQHIOmUa1no3UnBP7mMTz7S0JC5CI7ho8XmOKaVjNBGuY69w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5705.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(261223233116899003)(376014)(1800799024)(10070799003)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223327099003)(261009221727099003)(261009220027099003)(261026140227099003)(261009221227099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M2RIdzZidUZJdkt3enhMN3pjY1BLcjEwRVNpSDh0c1ZIalMyMy94c1FKUmRL?=
 =?utf-8?B?clJWbCsxVStnYlFpQ1Fyd0VTV09uMGZqZjNnTXpTWjc1Ujd3Y0N2cXRBZExS?=
 =?utf-8?B?cTFWSElwQ0h0d3l5bjF0a1MyV0RuL2hnT3NQMGJDWVZuVVROTzJ3NlJYN0tH?=
 =?utf-8?B?UXVJTkEzREMveVpwNE5JU2FDYVNaUVFGdGt0U1p6eC85QkdscFRFRzBoZFBS?=
 =?utf-8?B?UXdHdUJmdlkrZWJzaDY4MUxUcmwxeG1jeVRCTjh1WTA5dmpVaGJ6RTZGbU5k?=
 =?utf-8?B?dUZnSmx3MWI3WVRwRnVUMXVGMlZYbzZobXkwMW8wY1JxN2FONFBmV0pmd1ZQ?=
 =?utf-8?B?K0doemZnNU8zc0U4OFE2UEY2dTdPTnVaMjBKa0RqSm1MNWVwamVaaG8rZGhE?=
 =?utf-8?B?Tm1NdllyRm9xNFI1Nlh5dU5TOHVJL0ZqR21rWGJLWVEyajVEWHVnOWVRbEw3?=
 =?utf-8?B?WlIxMEkzd2c0VUFDbmo2OU9zby9NVWdpZzVSNmh6WGdad2kzMGMzeTNzSU9B?=
 =?utf-8?B?NUtGUy9PMjNhUnhlL2ZZOVo5UVhCbTZUZ2VVUFNYL1MwRzl6dlRDUCs2SDR5?=
 =?utf-8?B?TlBFUzRaL0RBVWU0WWdzYzFOdlFkM2FlaUxKS1pDUW5pamVjQTd2UkhzYTAz?=
 =?utf-8?B?eHcwWk9rcGlIdlRIS0pxQlpHTGZoeVBzQUhQRlBnS05oWmxZYWJCRDZtcElx?=
 =?utf-8?B?ZlRJTXRIazhKUW5WWTRKTU5QM0dsR0hZSFgrb1RBZVFuZWZsMFJNcHdaTVhv?=
 =?utf-8?B?NlBkb3pRT01Yb3JOaGpFaGJUZUVGUzc0UjRaazZzL0lhd1lYZnJRY0xyQ1h1?=
 =?utf-8?B?RkdFUi9pZG1qZGlJMVJWWEtlandvakxGMm9JRXBNa0p6bVhXdERFYUJsZjBx?=
 =?utf-8?B?WGM0YVp6WXZjbnAvQnpmcnUyeThESmU2MjZ3UllKRmhWNC94Z3RsclRRQ0Vw?=
 =?utf-8?B?TEJiU3pFK0hWMXNSRXJRWWdmVXhNclZOOFUvOEMvMXg0Mm9Ec0FLbkp6UmRy?=
 =?utf-8?B?VWhPSVVaM1FUUVlZSEhOM2x1a0R2M1I1QytiaUZlc0tzKzdTc2hlcldLUWho?=
 =?utf-8?B?bTAwR25Td3p2c1B2RlU3VW40dzJvYTJLZTFjVzc1ZmsrcDY2UDFUaFdPYkVF?=
 =?utf-8?B?KzM4NDcySTJraE1aUHpZTytmSFU3VTZYTk1jRGJKT2JjMXIydFdXdWJEUHhu?=
 =?utf-8?B?UlVvN28yMFFteFo3RWI4QWEyNC9za0duUlp5bU9RYXhTZ21tclJzMVFwemR5?=
 =?utf-8?B?bGovSkRzWFJ6U1NEbzY5dHBiajBUNTRhWTAweXpJQ0dPQUZ2bzBKV25KOXNm?=
 =?utf-8?B?NVRqOHdHb0tQZE9hUmd2a2QzQzRwQWVPUG5rTkF3TFoyM2NCdEg2TFAvMDJ0?=
 =?utf-8?B?bHlDSTdYc3NVd0tGU2tVeVNCaFV6OENsM0R6dUVGVVVKdVppU1EySzRkVW5D?=
 =?utf-8?B?ZTBqYmUwMWZncWxsWTBCQmZIVkNRSVp4bzcvd2ZBRkVzTFN6K2haNE1FV0FM?=
 =?utf-8?B?aVF5cU5HUFBaUno2SldOejJ5WVIrSlBCMC9MaE4rZVVONEVuZEgyR0N1U2o4?=
 =?utf-8?B?M0Q0V0lSa2pSMlRycnVtOUkyaFJKb2pjbnMxMWJnSnJCTjFLS3FuYWNpSVYv?=
 =?utf-8?B?OXM0YytmNk9tSzY4SUxnMHVlY2FJbDNOajdibGU2UzBVWWFHWVRMOURoeEhE?=
 =?utf-8?B?VTdQSGIvSnBGSENhNnFFUG93SWxlaXZWK0Q3S1ZCOFdHVjZYZFNjOEpqRXRm?=
 =?utf-8?B?UkhuMEhMRnZYSkFad05FSTA4NkV3clVtYzdNVGpKZm0zMlliZ0NoWEFtWC82?=
 =?utf-8?B?RVhWZXUxdk5DY0VBT1VibzRNT0xyUllmYkhSRlpUV01seHRLclIxSVpsd3NM?=
 =?utf-8?B?VlNmSmNib1FweFNwaUdlaEx1cVhBWWsycW5FYkJaT3lRS25hOW9NMm1YMTJG?=
 =?utf-8?B?NS81RkV4QXBEVFZDcVgybDVzOVdYVUtFOVNVRnJ5dDI1T011am8yelUycjds?=
 =?utf-8?B?M05NK1MwNWpHQURYRXN6VG5pUVB4NFZzd3g5WW5BRDZZMEpZKytIalFPZUxP?=
 =?utf-8?B?QmxleWR4Wnp5bW1OVGE3TVZXVEdYNkRMWHkxT2ozNTJ5ay9VN2FmZzM5Mllz?=
 =?utf-8?B?VE5vT3BjTVlycTRJa1FHNU9aSTFERFN1bTliZkZEWVhMeFRpK1g1NGRRdzda?=
 =?utf-8?B?OEV6Qks2WjFvTWFWajIzbmk3SDBLTy84ajV6bThtL0JRSXZCMUwxd0U3SHZY?=
 =?utf-8?B?M1NOaHdrUjluK1ZEV1MwVnM2SlJhdndoQ0ZCVGl5NEhnMnVPOU9NR0tJaHZt?=
 =?utf-8?B?MUJUei94UitXR0JGeVZMelZLTjZta3hQSGpvem1KTU9QMzd1ZlZhbkFJcmhT?=
 =?utf-8?Q?rzDA/MH6GgMB0ic/BnEFCIagpzZKP3mMGz8Uu?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee59c550-3a62-49b7-16a6-08df652ef750
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 22:07:30.3491
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EqGNQ6D2wVYWoFZ0BENFWpX5J4ImJMWxr3QsfMpbK1cU3WwehWq1H+CTw7k7uCb2RQFUin24H98o4+3Y5B/t9g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8530

On Mon, Dec 28, 2026 at 01:22:10PM +0100, Alessio Maroni wrote:
> Hi Yury,
> 
> Thank you for the detailed review.
> 
> Regarding the API arguments, in v2 I was using the nbits parameter, but I
> was treating it as the end position of the range rather than the number of
> bits to check. Starting with v3, I changed the parameter name to end, since
> it represented the exclusive end position of the range, and kept this
> interface in the following versions.
> 
> After reviewing your original 2022 patch again and looking at the
> surrounding bitmap functions, I think using nbits makes much more sense.
> The implementation has also changed since the earlier versions, so I don't
> see a good reason to keep the end interface anymore. I will align the API
> with the existing conventions.
> 
> Regarding the 1-bit optimization, you're right. I accidentally dropped it
> in v5 during the subsequent changes to the implementation. There was no
> particular reason for removing it, and I will restore it in the next
> revision.
> 
> I also checked the existing bitmap code for possible users of the new
> helpers. So far, the only clear reuse candidate I have found is
> bitmap_allocate_region(), where:
> 
> find_next_bit(bitmap, pos + len, pos) < pos + len
> 
> could be replaced with:
> 
> !bitmap_empty_from(bitmap, pos, pos + len)
> 
> I am still reviewing the other candidates you mentioned.
> 
> The original motivation for this series was to address the TODO in
> virtio-mem by replacing the open-coded bitmap checks with dedicated helpers.

Ok... At first, please avoid top-posting and don't trim the recipients
list. 

Below is the list of candidates that my AI has found in the codebase.
As said, I don't want you to convert every possible caller, but the
core users must be aligned with the proposed API.

So please consider converting at least those double-marked callers in
the list below. The clear benefit of doing it is that you bring more
attention from the actual users of the API, and that would help the
discussion.

The non-marked and single-marked callers may be addressed in a follow-up 
series.

Thanks,
Yury

--

** — core kernel functionality (lib, include, MM, generic filesystem and networking infrastructure)
* — other candidates I'd convert first
Unmarked — candidates requiring additional review

## bitmap_empty_from()

        Function                                     Location
 **     bitmap_allocate_region()                     include/linux/bitmap.h:748
 **     bitmap_parse()                               lib/bitmap-str.c:486
 **     xas_squash_marks()                           lib/xarray.c:134
 **     iommu_table_in_use() (3 sites)               arch/powerpc/kernel/iommu.c:794
 **     ethtool_convert_link_mode_to_legacy_u32()    net/ethtool/ioctl.c:374
 **     cbm_validate()                               fs/resctrl/ctrlmondata.c:131
 *      bitmap_test_range_all_zero()                 fs/btrfs/misc.h:217
 *      virtio_mem_sbm_test_sb_unplugged()           drivers/virtio/virtio_mem.c:568
 *      sev_flush_asids()                            arch/x86/kvm/svm/sev.c:169
        vc_ioio_check()                              arch/x86/coco/sev/vc-handle.c:86
        get_free_partition()                         drivers/accel/amdxdna/aie2_solver.c:193
 *      xlbd_reserve_minors()                        drivers/block/xen-blkfront.c:469
 *      is_pipe_enabled()                            amdkfd/kfd_device_queue_manager.c:103
        gen_l3_mask_from_pattern()                   drivers/gpu/drm/xe/xe_gt_topology.c:114
 *      cxgb4_get_free_ftid()                        cxgb4/cxgb4_filter.c:663
 *      mlxsw_sp2_kvdl_part_find_zero_bits()         mlxsw/spectrum2_kvdl.c:78
        RTW89_CHK_FW_FEATURE_GROUP()                 rtw89/core.h:6261
 *      hisi_l3c_pmu_start_counters()                hisi_uncore_l3c_pmu.c:429
 *      hisi_l3c_pmu_stop_counters()                 hisi_uncore_l3c_pmu.c:460
        airoha_pwm_disable()                         drivers/pwm/pwm-airoha.c:498
 *      rpmh_rsc_ctrlr_is_busy()                     drivers/soc/qcom/rpmh-rsc.c:805
 *      kbd_match()                                  drivers/tty/vt/keyboard.c:1615
 *      pmap_schedule()                              drivers/usb/dwc2/hcd_queue.c:265
 *      __set_free()                                 fs/f2fs/segment.h:486
 *      __set_test_and_free()                        fs/f2fs/segment.h:527
 *      xchk_xattr_set_map()                         fs/xfs/scrub/attr.c:289
        pldm_send_component_tables()                 lib/pldmfw/pldmfw.c:769

## bitmap_full_from()

        Function                            Location
 **     slice_check_range_fits()            arch/powerpc/mm/book3s64/slice.c:161
 **     iomap_is_partially_uptodate()       fs/iomap/buffered-io.c:797
 **     nft_parse_register_load()           net/netfilter/nf_tables_api.c:11769
 *      bitmap_test_range_all_set()         fs/btrfs/misc.h:207
 *      virtio_mem_sbm_test_sb_plugged()    drivers/virtio/virtio_mem.c:554
        bit_map_clear()                     arch/sparc/lib/bitext.c:110
 *      dbm_release_chunk_locked()          drivers/gpu/drm/xe/xe_guc_db_mgr.c:155
 *      idm_release_chunk_locked()          drivers/gpu/drm/xe/xe_guc_id_mgr.c:302
        gic_ipi_domain_alloc()              drivers/irqchip/irq-mips-gic.c:777
 *      dm_clone_is_range_hydrated()        drivers/md/dm-clone-metadata.c:637
        offload_pedit_fields()              mlx5/core/en_tc.c:3395

## Additional Btrfs conversions

        Function or macro                 Helper
 *      subpage_test_bitmap_all_set()     full
 *      subpage_test_bitmap_all_zero()    empty
 *      btrfs_subpage_test_uptodate()     full
 *      btrfs_subpage_test_dirty()        full
 *      btrfs_subpage_test_writeback()    full
 *      btrfs_subpage_test_fixup()        full
 *      btrfs_folio_assert_not_dirty()    empty
 *      set_delalloc_bitmap()             empty
 *      btrfs_find_allocatable_zones()    full
 *      btrfs_ensure_empty_zones()        both
