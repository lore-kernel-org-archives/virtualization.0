Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797136883;
	b=Uhp+nNTmC+Zs1xdGWyopP8NO6jHviYZBZqla1zxWuwxbGtGS8ukJ3RNCecasRp6aNHEz
	 5WDlvbzArjQ+p6Nn8raI29wcsB4ho3TX22cjLWshcJ4ERcUebCLuV0FoDWn6xjMIZdEgi
	 U/p4grAT9dv2O4vmb88mKFyAncv2OR+LUB5IHotypFsbQ7gylLuxDWcr+S9kK7F4mzUFc
	 J3RLttzx0DxaPOAFcLx5Au9Q/61xYcEb3UycTBqQOX2+emnmRMISSSH7HG3BzP4CPFsIN
	 J2j1e23ZVyScBryS4UIDduHN/7J2d2EKud08JJcSYCoBOmDuLQvKHckwyDlPckZ6C+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136883;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ebmltLtqKvdqsRnXMqpmzBGI7WiPpKj1OHZ1tkvxjMk=;
	b=ttBjbpmB+XMDVH1JfgpWwKD24GNzdNHjbx0s8oYMeV/XfZ0i/MqQMctaBib4x1Ob70ue
	 P8tB7oG5CVsOpMgUFpYIy3z6fs8hAPckO02aWiPGUxx3WMAGh+QL276EZBV8OZFhqT70a
	 sF5K/Pd1CbyfoajkoCw3t1bjmnRn4WuO1hYc1RtKpf0e7s+r9yzPe6kLroqLXVeF2iAqu
	 GTrHpv76DMy5fmhWTa1xIvWzKODrHl5yo8lnUtqXEMHSFgbW2+hYmffwnmmdIJVBGNI0Z
	 d1Fq4e8pvz9iBCq325r+jaVa7mE1pzyMf+rwy/veSIP4DiepgCDN+Tv0YsE16Pej/bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="rmainEd/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.23
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azolkn19010023.outbound.protection.outlook.com [52.103.12.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DB6606A32F
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 04:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45DB6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=rmainEd/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U8J+JPmM8Ed+lTmaTYFtriFUezzMYbJGnRmvWwhw/oA2yrpzLAZ7B9VNIZAJsZ8wgtDsgjj7VTgyAQwTNmpFoFc7B1AIix14jHqRS3uqvQnN6/0VMLspCykMEalI11D8rikIsDSPQUepCdGJ/7Uyzj37ydVaRgI4fTl0nusm5nLr0ryMxlX+7174mnAeOZd5tLEYsrhMHGRBt7FhS1rOw1fhfQCTmSURrZ2+LtTkihXVEbdaLcnPEVJcDp7b7d7iEkNBblH2m4pSNf2s16N0BChmkDD61mO64nSNoQtEQXQz28T+q1RM6SQ8uV26QSWqP33lTCjqHltfoSxLBnbzfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ebmltLtqKvdqsRnXMqpmzBGI7WiPpKj1OHZ1tkvxjMk=;
 b=DIIOT9PvouKvh09oWR5cvPBaZ+hbX33VVKWpeSkZPGgc2v8O1cRwxFxgyw74KZzCaGsNx2E+cpkTiGyXo2HIbtpmvORmCkS+7/Erk3vrxeCSAIbMtXWe/q5OKkPVD2U6TNVKw1GiEI5mXSLLYuMRqr1OcloE0hxe9mK7Da7kipV+JcvOCwPXWH9cRst81Jm4Nsw04uYDJBEybd4ToCxYBpddyM5vhtwgI7Z5A3ft2gJNpt3XEsOf6NMvXDpdOLafd/45v8Fhzb3IJrYjt8TeQE8f2zyabHPC/2bJ85GpKdtS5RlIaED5MZoEfDWLhjwgoW2cjO4BBv9Jc6SgmFhQgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ebmltLtqKvdqsRnXMqpmzBGI7WiPpKj1OHZ1tkvxjMk=;
 b=rmainEd/4aZLO61RjNn2inRXOt/KY2YRXIHbvoo+qzbRCZ9wDLf8Jfd+3pT6a3dfiDN+PZLfrMEsb2+9hgzF7tgKwp4zHEutR3OQ62bSuINw4TNc6D9cNa5vqDbrUvF9T7B5GKjIy9yhOC7ROLY1vtkcYepictK/1KiUG4BXdfiH4VFgXB0PNNf5Q4YSwqWlRIn7W30xONw0hkIpbdowt9sNzkJFvTR1DzJR/CcE1Kv2lyQz5hrUhXDXSpDFfo+Q0U1i7x84W4fa1bnbtuA4Zs2FhNLQ8dI8AGrlM4PwqnzkIt1z5R0VmdZU672toUmL54QnApS5UDTvz/Pn8L+usA==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 CH8PR20MB995349.namprd20.prod.outlook.com (2603:10b6:610:2ea::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sun, 13 Dec
 2026 04:41:21 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.005; Sun, 13 Dec 2026
 04:41:20 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
	<jasowangio@gmail.com>, "eperezma@redhat.com" <eperezma@redhat.com>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] vhost-vdpa: check DRIVER_OK before mutating vq state
Thread-Topic: [PATCH] vhost-vdpa: check DRIVER_OK before mutating vq state
Thread-Index: AQHdirwgk37JrRR/xkie2M6J7lm7eA==
Date: Sun, 13 Dec 2026 04:41:20 +0000
Message-ID:
 <DM5PR20MB213465BE22E7311A0E6F8305D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|CH8PR20MB995349:EE_
x-ms-office365-filtering-correlation-id: 9a37a327-0320-4c86-7b01-08df58d355b6
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|8060799015|4140399003|39105399006|5040399003|19101099003|24071999003|8062599012|31061999003|7071999006|20031999006|12121999013|15030799006|15080799012|41001999006|24121999003|22091999003|40105399003|26121999007|260806224601699006|261007181701699018|3430499035|261005200801699003|11120399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?gb2312?B?ME56RkZvblcrL3VKdjc3b2ViYTJKd29uMm1TNGtOc1VnVTdjV2cxM1J6dHdG?=
 =?gb2312?B?RGU4U1o2bGJJa3FKWWtYVnZMM25wbnlOS2dKQ0Y3Q1pPZjMzRVptK3VRWXo3?=
 =?gb2312?B?elhWUDFGRHAveU5wdHBVUmswdVdxU2ZOQmkyV014Q3AxVlRETWkwWnd6YW13?=
 =?gb2312?B?QnV1SWNuNWg5d1BIVTJ4a3FaRDVuV3U5RDNnd0hIYkd2UVExV2JDTjRWNzJi?=
 =?gb2312?B?OWROYmo0blBGdTVYUGc4U1NlQkR2WXo5eUdpQ2hPSlNkWEJvSlduMmRnTVE0?=
 =?gb2312?B?UDV0ZXZ3cm45WnI5ZlhqR0lwb0xOdDd5OVh1NGdZcEovYzhpRUhHbHpzdSth?=
 =?gb2312?B?MCtFSk4zNy9aRGRtWUthRXM1dUVIVTBhTUZQWUJhRW9PK0N2NEkzM2JKQ2Z5?=
 =?gb2312?B?dCtnWXY3K0lwbVJYcTZSSnlvalZla1I5QWt3WnZrRFA5UWhOdCtjMi93STZ5?=
 =?gb2312?B?amZNS2JPUUhxNDE2YnVGdzA3R3VHZU9EZlR0L0Y4RkV2RDd3OFZiWWtNSFNP?=
 =?gb2312?B?bndSRkM2MFpUSTlaQUdSTGlIeWlRbEdIdzRLT2V4b2t3aUsrcTEzMWhEYTdk?=
 =?gb2312?B?aTF4aFZJenhQcUlyUUpyU3NiN2ZnMWE4OU5ETEF6cWlNeFpRNUF5Tm85SUtz?=
 =?gb2312?B?ekpPbUdRWlUweGFxVzR2aGs1YzNKckZabGJ0M2ZqaWhRWFc3K1VEN1oyTFdp?=
 =?gb2312?B?NUZFWTVXNmNzb2VtNUhoOGIwTW1LVjJDN3VIV1Z2bG1Lb3FJMXREcVVIK25r?=
 =?gb2312?B?K3phVzl1YVRRNzFFUmQrQmdXLytuV3FQcDQ4U3R4YlIzOHhsN0lmcm5DRndj?=
 =?gb2312?B?QmFsaFU3MThOTklIUGdDYzFmZjI4aktvQXNlQXFmMVFMTXpQSlliUWlHb3BU?=
 =?gb2312?B?dkM5Z0R1WERraVk1WmJiUlJYOWhrb0dVd1hpT2ZYNDZKVFhMTFQ5WXRmOXZY?=
 =?gb2312?B?TVI2L1BGclFodG9QejJlTXV4TkpKMmZabjdHRkFqcllzVzRvL2M5YzRoWUoy?=
 =?gb2312?B?dHdxaXZxenhaZnNia2w4cjZhZHhvOE0yNkNIZGpKZEFJVlJaYnUrekMvMFdJ?=
 =?gb2312?B?UlFjVGhBU2lGUlNobVVrek10N1dKdUFXQTNaT0g1SjBxK1NIWks1b01GcWxw?=
 =?gb2312?B?ZUI2NUJRS2RUMFBsQ0MwZXFxMzBKeURLT1hub29laGl5NlFHUjZxYVRYNThG?=
 =?gb2312?B?WGI4RVEybWk5MHRmMEhnelJzaDdUY3F3eWt1SnIxdUhocFNnRU9SbjBKU05z?=
 =?gb2312?B?cm5KMUN4SHVXUWZ0dlpkVTZNV24vc2RveTJ5SEIrNk5mV2dndFhhMGFFWkV6?=
 =?gb2312?B?MlhCc3hhREVqbEFaV1RPMVhOZFRzaHhLU3l4ZzZ3L2poREQwdldBcnFjKzlq?=
 =?gb2312?B?ekFkRURzZU9uZElxTVBlZ3NEdjRQcWhEMEdDb0EwNVF3Y1AybjVaZWlKQWtS?=
 =?gb2312?B?M3VGTXpmYVI0Z2ZkbUh6Z1RFb3pwTVkyUjNXRCtPSkVTcVJNV2RIT0FHNFlT?=
 =?gb2312?B?WG1HSEtBT3krNnFGQ25BbUdhNGd4MTBsYmo5R2tFejBGMysrd0ZHclpRbE1V?=
 =?gb2312?B?L3lTVmNxb0xiWXpHem84WWVOYThhczl0UDlNZ1gwMlpxQ0dGUEJVS3VrNDVO?=
 =?gb2312?B?b3dDcWcreXdSUnZGZnAwMFFZbC9PdTJIY2FIWEg1VUhuZ1dWSmwvRUhVUStG?=
 =?gb2312?B?bGJvcFdZbytBd3VUdFZaL3RpV0N0eEJKeTF0SEtva0hENVEyaGpBSWVTRHND?=
 =?gb2312?Q?e04HWuC8TC/i3nhtVCeJZOAO2+rTZwmSBBQCk1l?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?RUFuaXA1L1FHWTAwVjJtVjFtUm5HaGZFTGNFMWVhUXVjUHlTcnFPMkhpa1hk?=
 =?gb2312?B?WTRVdVdFYTVtdDEvS3dZelpRSEF2bUErMjNNNjJJa25pVlJWTWtpSnpQeGJK?=
 =?gb2312?B?UFBiN05yZTJ4ME9LZ2k1UWJUVEdPQmRDMjlGUC9QSTZqSEJHRGF6T1RNNTM5?=
 =?gb2312?B?MEh0dE00aHFCMXM5QjFKb1c5czRGZEIrTVg5c2dXT3lWbXdXa0ZtdzNQdmRm?=
 =?gb2312?B?b2RIYVZRRjhlclZnNzhiOVVMR01nZnVDZG1XTTljNDg1QUlkdjJUOWF5OGg2?=
 =?gb2312?B?Yko0VTFzcVdWT3RSVm9oY1VPV2JGUkRsY2tQUmFvUHJxTE81MDY5dUc3OVVL?=
 =?gb2312?B?MXlvU1IrdmlzUXFUQjVRSzZRbXpHNUtFazZNRlllNjNmbE5zMjNiWUg4QnhC?=
 =?gb2312?B?bFZDMHIvc3lkZzZzcWQwSUg2TXVpL21STkxpblZndnlVM0V6dWhjRjlCRjY3?=
 =?gb2312?B?OEZadGRRWEIxbUtIemFGeCt1SkRtcG83dGxwZDA3SVBUeE9BMGxBemEramhY?=
 =?gb2312?B?eG1xR1psTHlTZXBiS3I1TGNUaGpnc1BQbHRmUlpOeERmNktrTzkzbUZuMUZk?=
 =?gb2312?B?MEhnaWxkTDRSSFl5cU8vcWZKb29EMTd2QllmTktXK1lONjZHSGwrbHRnQ2Vy?=
 =?gb2312?B?Y1hhbGd1YVYwWjNTQStkMXNoME9sODZ1ODBERzZIbW5WMGpraU0yc0JiTER1?=
 =?gb2312?B?R29WdnRHSW13MmlQd0plNndqSFdieWdNRlNKN1F3VjFnYUlNRGZYWHpEUzJh?=
 =?gb2312?B?SzVMWlk5ZnVzbTFyTmtmdDMxODVpUDlteER0K1BTbUVRNG16VVdyV3d3dGhM?=
 =?gb2312?B?azNwNS9VWVRYb3hVZFljQmRyZVNzKzQ4ZGVYRTVyY1A4SnRlcXBQK0Jtc2lp?=
 =?gb2312?B?K0VPZzVvWUsyZVFZaW5wMlFhRWI2NldHV3JwbG1WcTZUendaWGNwSmFqNXZ3?=
 =?gb2312?B?bE13dGVpS2lDUGRnMDVLdTh6eEhMZW80TGpZWUJUWUFJaUFoQ3pIczl3dEpu?=
 =?gb2312?B?NDg4T2xxbzE3a0VjeTFUZmk3M3FrMXd2V0pQaGJua3VZMkkxemd2c2RnVlo2?=
 =?gb2312?B?bXhtVmFYUll2blcrS0F2Z1RCK0RrQUI1ZmdCTXpCRm54NzRoVEN0N1FYOUpn?=
 =?gb2312?B?cGZqTjVZL05GMm9VdHpTaWtTQ25MT2NFaVRTYU1VRzVUb0NYWDB0Vk5qRjF3?=
 =?gb2312?B?cHAzWDEzUGlGSUpxb3Rvc2ZnOW0vOW5keTU3WnU2YXlibERMMGxsMnpxTExF?=
 =?gb2312?B?TjIrUHB0V1JOOTVIWFFMN1c3ZjFCZWF1T1JzRDZHb1hGd1VVQW4vSlpiNS9j?=
 =?gb2312?B?aFhhWGVhdnJ4RVlZalYwakdZSW5HdU1qeHVTWjJTY3ozV2taK05VWjFJazhk?=
 =?gb2312?B?R0pIa0ROM0lsaEEyK0lQejdxL056OWJXR0U1UnpueUgrcndDWEdDTVVpcjR2?=
 =?gb2312?B?cGoxQ0RodzN0cmYxc3ZraWRFVE9wVGN4QmlxZzhLaW9QeVl6ZFZVVjZZV2Ev?=
 =?gb2312?B?UVQ0TzJQekNXUkhpTXZtOWFOdGlycFhzVzBWNzFXUkoyZGJSVUhOWXExSjFk?=
 =?gb2312?B?dHduRk52ZWRlVitIQ2ZKcmNVU04zZkppTU5sTEc5YktEdHpZcUYvMk1QNGlI?=
 =?gb2312?B?dE1zbFpvVDVNbTJsR0pMTDByc1pUTTZrNWdCZXBsalZtak1IQ1B4Y3FUL25p?=
 =?gb2312?B?bGwyZkxnazRkeUtiU2c4UXgwTkRmNGdOemgrTGxIY2MrOGtRcXNMK2pMa0RD?=
 =?gb2312?B?cmhoeGh2QnAwTzFySGp0NTAzRk5CM0lmVzQ1bzNySVlvUmF0aVBDdE4wZy9u?=
 =?gb2312?B?YzhWMk1wU0NHSGs3VUdEQjdhWnpmSFpEOEV1ZmxDM1BtWlZPbTJIL3g4VXA3?=
 =?gb2312?Q?W4t5dsc3k4KBS?=
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a37a327-0320-4c86-7b01-08df58d355b6
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 04:41:20.8250
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR20MB995349

RnJvbTogbHVuYSBsaXRlIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgoKdmhvc3RfdmRw
YV92cmluZ19pb2N0bCgpIGNhbGxzIHZob3N0X3ZyaW5nX2lvY3RsKCkgYmVmb3JlIGNoZWNraW5n
CndoZXRoZXIgVklSVElPX0NPTkZJR19TX0RSSVZFUl9PSyBpcyBzZXQgYW5kIHYtPnN1c3BlbmRl
ZCBpcyBmYWxzZSBmb3IKVkhPU1RfU0VUX1ZSSU5HX0FERFIgYW5kIFZIT1NUX1NFVF9WUklOR19C
QVNFLgoKRm9yIFZIT1NUX1NFVF9WUklOR19BRERSLCB2aG9zdF92cmluZ19pb2N0bCgpIG92ZXJ3
cml0ZXMgdnEtPmRlc2MsCnZxLT5hdmFpbCwgdnEtPnVzZWQsIHZxLT5sb2dfdXNlZCwgYW5kIHZx
LT5sb2dfYWRkci4gSXQgYWxzbyByZXNldHMKdGhlIElPVExCIG1ldGFkYXRhIGNhY2hlLiBGb3Ig
VkhPU1RfU0VUX1ZSSU5HX0JBU0UsIHZob3N0X3ZyaW5nX2lvY3RsKCkKdXBkYXRlcyB2cS0+bGFz
dF9hdmFpbF9pZHgsIHZxLT5uZXh0X2F2YWlsX2hlYWQsIGFuZCB2cS0+YXZhaWxfaWR4LAphbG9u
ZyB3aXRoIHZxLT5sYXN0X3VzZWRfaWR4IG9uIHBhY2tlZCByaW5ncy4gUmV0dXJuaW5nIC1FSU5W
QUwKYWZ0ZXJ3YXJkIGxlYXZlcyB2aG9zdF92aXJ0cXVldWUgb3V0IG9mIHN5bmMgd2l0aCB0aGUg
dkRQQSBkZXZpY2UuCgpDaGVjayBWSVJUSU9fQ09ORklHX1NfRFJJVkVSX09LIGFuZCAhdi0+c3Vz
cGVuZGVkIGJlZm9yZSBjYWxsaW5nCnZob3N0X3ZyaW5nX2lvY3RsKCkgc28gYm90aCBpb2N0bHMg
ZmFpbCB3aXRoIC1FSU5WQUwgd2l0aG91dCBjaGFuZ2luZwp2aG9zdF92aXJ0cXVldWUgc3RhdGUu
IFJlbW92ZSB0aGUgZHVwbGljYXRlIHBvc3QtY2FsbCBjaGVja3MuCgpBc3Npc3RlZCBieSBBbnRp
Z3Jhdml0eSBhbmQgR2VtaW5pIGZvciBhbmFseXNpcyBhbmQgUUVNVSBLQVNBTiB0ZXN0aW5nLgoK
Rml4ZXM6IGEwOTQ4M2M0MDY1ZiAoInZkcGE6IEJsb2NrIHZxIHByb3BlcnR5IGNoYW5nZXMgaW4g
RFJJVkVSX09LIikKU2lnbmVkLW9mZi1ieTogbHVuYSBsaXRlIDxuaWNvbGViYXJuZXM2MTAyQG91
dGxvb2suY29tPgotLS0KVGVzdGVkIG9uIFJJU0MtViBRRU1VIHdpdGggS0FTQU4gYW5kIGxvY2tk
ZXAgZW5hYmxlZCB1c2luZyB2ZHBhc2ltX25ldApmb3Igc3BsaXQgcmluZ3MgYW5kIFZEVVNFIGZv
ciBwYWNrZWQgcmluZ3MuCgogZHJpdmVycy92aG9zdC92ZHBhLmMgfCAxMiArKysrKystLS0tLS0K
IDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvZHJpdmVycy92aG9zdC92ZHBhLmMgYi9kcml2ZXJzL3Zob3N0L3ZkcGEuYwppbmRleCBj
OTEyYWM0MGMuLjk2OGE5ZDBmOCAxMDA2NDQKLS0tIGEvZHJpdmVycy92aG9zdC92ZHBhLmMKKysr
IGIvZHJpdmVycy92aG9zdC92ZHBhLmMKQEAgLTc0OCw2ICs3NDgsMTIgQEAgc3RhdGljIGxvbmcg
dmhvc3RfdmRwYV92cmluZ19pb2N0bChzdHJ1Y3Qgdmhvc3RfdmRwYSAqdiwgdW5zaWduZWQgaW50
IGNtZCwKIAkJaWYgKGNvcHlfdG9fdXNlcihhcmdwLCAmcywgc2l6ZW9mKHMpKSkKIAkJCXJldHVy
biAtRUZBVUxUOwogCQlyZXR1cm4gMDsKKwljYXNlIFZIT1NUX1NFVF9WUklOR19BRERSOgorCWNh
c2UgVkhPU1RfU0VUX1ZSSU5HX0JBU0U6CisJCWlmICgob3BzLT5nZXRfc3RhdHVzKHZkcGEpICYg
VklSVElPX0NPTkZJR19TX0RSSVZFUl9PSykgJiYKKwkJICAgICF2LT5zdXNwZW5kZWQpCisJCQly
ZXR1cm4gLUVJTlZBTDsKKwkJYnJlYWs7CiAJY2FzZSBWSE9TVF9HRVRfVlJJTkdfQkFTRToKIAkJ
ciA9IG9wcy0+Z2V0X3ZxX3N0YXRlKHYtPnZkcGEsIGlkeCwgJnZxX3N0YXRlKTsKIAkJaWYgKHIp
CkBAIC04MTAsOSArODE2LDYgQEAgc3RhdGljIGxvbmcgdmhvc3RfdmRwYV92cmluZ19pb2N0bChz
dHJ1Y3Qgdmhvc3RfdmRwYSAqdiwgdW5zaWduZWQgaW50IGNtZCwKIAogCXN3aXRjaCAoY21kKSB7
CiAJY2FzZSBWSE9TVF9TRVRfVlJJTkdfQUREUjoKLQkJaWYgKChvcHMtPmdldF9zdGF0dXModmRw
YSkgJiBWSVJUSU9fQ09ORklHX1NfRFJJVkVSX09LKSAmJiAhdi0+c3VzcGVuZGVkKQotCQkJcmV0
dXJuIC1FSU5WQUw7Ci0KIAkJaWYgKG9wcy0+c2V0X3ZxX2FkZHJlc3ModmRwYSwgaWR4LAogCQkJ
CQkodTY0KSh1aW50cHRyX3QpdnEtPmRlc2MsCiAJCQkJCSh1NjQpKHVpbnRwdHJfdCl2cS0+YXZh
aWwsCkBAIC04MjEsOSArODI0LDYgQEAgc3RhdGljIGxvbmcgdmhvc3RfdmRwYV92cmluZ19pb2N0
bChzdHJ1Y3Qgdmhvc3RfdmRwYSAqdiwgdW5zaWduZWQgaW50IGNtZCwKIAkJYnJlYWs7CiAKIAlj
YXNlIFZIT1NUX1NFVF9WUklOR19CQVNFOgotCQlpZiAoKG9wcy0+Z2V0X3N0YXR1cyh2ZHBhKSAm
IFZJUlRJT19DT05GSUdfU19EUklWRVJfT0spICYmICF2LT5zdXNwZW5kZWQpCi0JCQlyZXR1cm4g
LUVJTlZBTDsKLQogCQlpZiAodmhvc3RfaGFzX2ZlYXR1cmUodnEsIFZJUlRJT19GX1JJTkdfUEFD
S0VEKSkgewogCQkJdnFfc3RhdGUucGFja2VkLmxhc3RfYXZhaWxfaWR4ID0gdnEtPmxhc3RfYXZh
aWxfaWR4ICYgMHg3ZmZmOwogCQkJdnFfc3RhdGUucGFja2VkLmxhc3RfYXZhaWxfY291bnRlciA9
ICEhKHZxLT5sYXN0X2F2YWlsX2lkeCAmIDB4ODAwMCk7CgpiYXNlLWNvbW1pdDogMzY4YzhhYWFl
ZjVlNzY2NjQzMzljNTRkMzY0Y2Q2NWUwYTE5NzBiMAo=
