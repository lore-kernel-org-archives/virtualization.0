Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798352456;
	b=dLjmeLoTVPXsoMRN295oLjXSGWOLIihKGMAaOpz8guHrqmdlefXA+BekVmIrMAreipxI
	 gbZ2lgfSoNYGwedWrRYREgiMXZxpgHCpU1hB2o2CtZn5dnTEeAa5bXDcJfArqJrD0FF+C
	 mQLOdpPfr9FRqFvDAsDNAlvvqa/9TjeMwaA+Tncu/2X/2sNUmDbeMTo5s7PsSzdSUmluJ
	 9skB/js/pJ59Ixo59GnHHn8A4Rw2W1iRCMafPRfMAMEaVWlGg0rltrhwXXd523SEVG3jy
	 VXp3spcKzWqEq+1HFfwieQEtdfU4G+R9nx5r80nsAcUnyhdjgAU5o91OFPrGX03gigw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352456;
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
	bh=jKw7rmR9Dlo0A1QNQCOUebDXE9KebdSiOE0X4jqgmVk=;
	b=ZDdNJGIJfAAswCF9NcYJMisn3qbofKByUE61ReXTkRBg7YssoT11evvBPGys4iiPL//+
	 bKLNqSOYJRqSGsmACRe/+6W6gViRy3S5NsbZXt0QsXFooxpJUWV7Wks24c2AZXESqb0Fh
	 i/k6G/hoMkJ7e4pRpyAlxWcNiL3XQ5l5W71s2+UP2Pb+V8lnZf6Ks1SjYAc3xm6zL5eQG
	 V+c2ymS6sy2hKjAtnCjBKtpLYl55eYEzkgKGh0D3WlUViVSq2/mSzmf1W8MDUC1DhUtyO
	 VjY2380I+ak02lY/41NRmGezM24Pl9w7Z3rfYBm/Onks9En/HBKj9btmtJWbG0Z4KqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ss929DK+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.6
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010006.outbound.protection.outlook.com [52.103.66.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C033606A321
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 06:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C033606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ss929DK+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cd5Ns0kxp3wj3NKl0F1ZnN7kGKFqzrD3BPDKUWAux9MSTdf2V9cfAP/ugzK1i2IDvZHb9CBp97zgovp7hfkyG1HycjHFOp+hvw5rE5jZauhZJ/kaxGz8mGWEVoaU9r5T1/gVhDMSfYpwbaLJTiL6YEAY55GWfWFI4T4Zx+tepjxYuDxp56Yh4Odf7K9NRrsLQWVl2YucnOJ3qdRM/BO4y193YAYVTKvr97ReQAwXYrAz3rkvP4CjJ4UDJ2hlyrTA0TEGrG6/rHErRoOiM861GxUtVSzcfknv5p27spGehCmoNJ5j+LDzbiC8KNtF24uzaHtEbrMDROQWHtMg5Lon2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jKw7rmR9Dlo0A1QNQCOUebDXE9KebdSiOE0X4jqgmVk=;
 b=TXc8LrCLW1po/gnAqPxd5ePP+Vj0ZsFAs2kiQycK2lbwuasYAZMLhwEB4z3bBNqPq01LEfT2jEhej2zxc7cc/D4t3rcE3yymocAhqBYYUZXRTCQi6r5ALKMpdGR4M6cELMtYaPenlz2Z5dGR8Wz0CXFX1e0bCBq/fqKbLAagQtwsCNGuwNEkE1Vgs/mW4fGY/qF6isvxg28bIs8MdycVDFNdGr0Vm+s6Vms1Ea4JQQ0oiT36K8woJ2FC56yofB4hDfW06IFErxl51R3f/ZjSQA1x13knP5ySjmZzNkaRkNxnz92uT9XD1kX8Dn1JK2aSPU6iePIA9e63WXQ1rB6sVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jKw7rmR9Dlo0A1QNQCOUebDXE9KebdSiOE0X4jqgmVk=;
 b=ss929DK+KdkAVa4IpF8GZmMxNyNm7csKSYaBk738GsluvSwBL63iybk5zPZwdeFVZCbGOml07JaVej5+eQofjH7LRWXQm8GYVQbfGCLLHPncgphH/hOdfxclrr2xOTQE+gMpC/F4ayIoixmXikYRNf3wmnmAgb21ZOlr/p8BGOaSMEQkCfjGkbiFzTcnodklTgA7mUUqKOm42dfKtjj/qN5zSV6B0NI2vRm0gG3N+/oyPyQWQ3b6kfFUlXm1opykAKFZR/Y0/D1bAOQZ6+3cVElDaOSfo4I14+pvhfJmw1pD0QMlyb2xnYnFJgVZlucwVu3JaOrZW68THpiz1UU0Ew==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OSZPR01MB8081.jpnprd01.prod.outlook.com (2603:1096:604:1b0::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 06:20:50 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 06:20:50 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_net_v2]_virtio=5Fnet:_fix_teardown_and_?=
	=?us-ascii?Q?queue_access_after_a_failed_restore?=
Message-ID:
 <OS3PR01MB102514F683DCC58226A693AE6E723A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: "Jiaming Fan" <fan.jiaming@hotmail.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, "Jason Wang" <jasowangio@gmail.com>, 
	"Xuan Zhuo" <xuanzhuo@linux.alibaba.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>, 
	<netdev@vger.kernel.org>, <virtualization@lists.linux.dev>
In-Reply-To: <20261227041007.14042-1-yanhaishuang@cmss.chinamobile.com>
References: <OS3PR01MB10251117FA7F17F9A35C844D4E7512@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<20261227041007.14042-1-yanhaishuang@cmss.chinamobile.com>
Date: Sun, 27 Dec 2026 06:20:47 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0029.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:5::9)
 To OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <1a387352-de04-4a05-83fe-00af0e8154e9@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OSZPR01MB8081:EE_
X-MS-Office365-Filtering-Correlation-Id: 09456440-951b-41bc-8629-08df63e18d8c
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|6090799003|8060799015|19110799012|261223233016899003|51005399006|5072599009|15080799012|24021099003|55001999006|22091999003|24121999003|10092599007|25031999004|23021999003|41001999006|25010399006|10035399007|3412199025|4302099013|440099028|12091999003|40105399003|1602099012|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?SE5vVFA2N0JXN1pKdW9zTE80d2wyaVpxcXZ3a3RVVHpVWUF5c3ZxZXZhVGFm?=
 =?utf-8?B?dGFiYXE5OTdBcVpRZ0NaK296d1JvbHplanZRa2paSkRCaVRySmlmR3ByanZW?=
 =?utf-8?B?ZnhMOTlVZDFsaXkvSVI0alJqdFB3Z0MzNFlCYVlQZ3pBRmo3Zi9KWnRDWGY3?=
 =?utf-8?B?TEhsc2twNTJ2YXo0L3FUM2EwTW9BazcwaU9JeUJaZnFKd21WbENtckZ2eXVt?=
 =?utf-8?B?NWZhbUxTZGR4d0xvUWJYZU1aSHJhMmpWajh6dHA5OU9XcEZDSEpWbEhOWGNn?=
 =?utf-8?B?RzRjVHp3cElkT3FlMkk0Mng0ZFlUU3pyYVdabjBHZXU1R29SNkJFaGMvZHpo?=
 =?utf-8?B?ZG1qQUhuSUZZekpLYnVDOTNvTkQ3Q2s3WkppZHl5b2g1OHNkWUxJQXhMWlBQ?=
 =?utf-8?B?b0NOeFVFZkVmUUxONm5rSVc5Y24wRTVjOXFuTkxiTWlxckV4SzB3NnpHRHBq?=
 =?utf-8?B?WEpibXFjWFlxMmMvK3hoeHYrbFIrTTA5QW9BMzhBQi9iTEJsdllLYWN1NDQy?=
 =?utf-8?B?UE1jaEI3dktsRzFxRWdnRzJ4R0RySkZEQVdFR3dqTUdxZXM1U3pHcC82WFJu?=
 =?utf-8?B?d2lUbXY0NzVDeWtrVGI3dXZhbVVOZG83VWZ2WVl4WWJTbVlaM1B4ZlJDOUtD?=
 =?utf-8?B?YXNnSzNrOHFZUFB4UjRYaHZPbWQvT2N4MW0xb3NSQzlpcjk4Sy9GbWFwQXQ4?=
 =?utf-8?B?NHpKS2hjTW5mN3JiZGVjeWs1UjE5NVJSR0E5NEh5bVNCYmpIMkNyVVBWNkFC?=
 =?utf-8?B?cHVXL3RZODdRaDZKRVpkZDc2cnBvK2gvcUpHSHlrTGgvZSt4TkdPTTVsN2ZP?=
 =?utf-8?B?R1ZzYVRVVUhTamdEUXZvdTFmK1k4TlAwNHRVYVJqNmxySWsvUjdwTU5UTmgz?=
 =?utf-8?B?d2lYTFZrRDA5RmkrcGtkanpyV1NDTEdSWW1QcG5OWXl5ZnpBNWZoeGJIQTc4?=
 =?utf-8?B?UGp0UVpFcHZpRm9LLzFDUlVRRjRyNStLbDVWb0pCcVFqQkhFbDY1V0dBNHV3?=
 =?utf-8?B?clFXRzdoVW9lWXMzRGlUTDJJWTk4SlkrTDY5KzV4dlZJaFE1NVRNMk9LTXFM?=
 =?utf-8?B?eHNyZU92V2RCVmRSUHVWRTFFU3ArUVRNR05XcEN3cmVZSzNSU2kyanNpMFdh?=
 =?utf-8?B?MElTSitRcmtiUmQ2ckl4K1dYeGlqWUh5Z0Q3dWphb1N1N2RhN2V3TEtvWER3?=
 =?utf-8?B?aHpuZGlERmx3Tlh5cDE3S0lCL3l3cUt4cHNFU1lFNnlIVmFLZ3U0TGV4enNu?=
 =?utf-8?B?cUhrcjRSZ2JpQ3JGd3JRMHcranZhUWNoYXRFUHdhajNST1RlcExRb1grL0VG?=
 =?utf-8?B?elQ5S0k4MzAvaUdCV2hMWkRHZldmbkRSTXpPMmRqWE84aWpDM29nbFBmYmh2?=
 =?utf-8?B?M2NYemdwbzI5K2Jad24rTHRlaWRlbS81WHhta3dKY3FCWVR4a0RyRTNqRWQy?=
 =?utf-8?B?b1ljNDQralNjN0xVSXJLRlRoZHdrNUJWRWNQQ254M3BYWk5QU3dDWWc4Vyta?=
 =?utf-8?B?WjdoWDVqVEc4dVQ5UER0Si9ZbnlRYTJObUdycjM2ZFFnZm1pdC9SU1VUU3Bv?=
 =?utf-8?B?MUY5c2xGT3pkRWFRT2VnNkhPcHdpTThpMkZrNVp4MVVOU2E2UTJ6blVwZCt4?=
 =?utf-8?B?S3ozWTNTQUU2c1hGSzloc2dXUW02aDFST1Fyc0FhZkVpd0haVVN6dkgrQXov?=
 =?utf-8?Q?SBVY3gYZfs5SS0n/2cBi?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d1BRL3RraDd0TkJnVWRPSlF3dDFSQzFrd0dnT1RjZ3k3MEpSNEpRZ2FINmIv?=
 =?utf-8?B?a256WEcwRGdYVzdHN1JKdVpXaHUyY2hvcmlvNkVjZ1ovUVhseS9oMHkzajhX?=
 =?utf-8?B?UHAvSnVPREFQajJmZWJTN2RDWG9PTCtQeXJ2S293eGZXSGRGbWhLRVA2bGx3?=
 =?utf-8?B?ZVllU2czTGtJUHdQUW1mcllxNU5LV0hDVDFmWER2dzhWVGRDb2Q5WjNlMGc0?=
 =?utf-8?B?cWtGZWZ3OHRTeSt1aysxYnA4VWZsRjhjK1YxRzNyRE5ZL0ExeVBBKzcvTk1N?=
 =?utf-8?B?QW9wRlZ5emx5blRPSTl1d0lUUFd3VzNUYTZwNS9yVTJUdDF3elBQVXd2WFBj?=
 =?utf-8?B?cmVGNFdqTWUxeUlDbUp5blY1YzkrOWZSa3B0RFNYdm5ENUl3N2NnazNyUzFY?=
 =?utf-8?B?OVc1MU9kcUh0dHEwU0cxeEcydWg2YnRSWHNUdEhhY05UOU5nN3RwUzBlV3lV?=
 =?utf-8?B?UXFjVEVtM0pscUY0RXhsditSRS8yZ29ZUTZWbTh6UEZLaE92cVF5aXFPdFlQ?=
 =?utf-8?B?Q0dVOWM5U3NRdlcxS1BRSUpFc044VDdadzB5dXArQVJ2Y0NZWnF5VC9OOVN0?=
 =?utf-8?B?bEJROVNvdFo0OUplNDhqK2ZnMERBS1cycDd2QlZTRUNGdlkvOWh2TFRkYlF6?=
 =?utf-8?B?QnhXdEtiY2kzQ0R1YXhsb01iZ1FER0xlZS90d3FObmkzUGFocDJhYUZzbzdP?=
 =?utf-8?B?RFhwOHdJWFhIa3RhMGVnUUo0Sk9JWkcxVksxbEdocys3OGE0VmhPSVAvKzNU?=
 =?utf-8?B?eVQ1SFhSanVacVU4Q0l5Y3lzK3Q1WUE1RWhyaWsraUxBZHNmVnJVUmZSdXk2?=
 =?utf-8?B?MEdwbWRjZGVsbldiSGE1RVpXRjMwS0FEQlpZalI0RVVkcS9uKzFzVXR1Q21w?=
 =?utf-8?B?cXVrUGZ1czZDVUxmd2x1Rk9SdmpxMldZOHhqbTBWSUY2dlRIRkNMUW56UXp4?=
 =?utf-8?B?SVJWZlVhOWhDcFMvYTRMSWkvQWt6YkgwUEJMSVBvMDByQmZuR1lFTlAybUJP?=
 =?utf-8?B?bkxZb1RSdmxENDkwTStHR010SnZ0d2pYaitnaFN6T1RvNlp5VE9vSTRwTUYr?=
 =?utf-8?B?NC9wMXg0RWZnbE9QWURsUnRlaFJTeUlkcEp0eFpkdkNZeEY1SDdvM1RiQkY2?=
 =?utf-8?B?NFd0bmNVcXVVMHBPWlRGbWRpU2VacmtSZ0FhVkxQcm10SWVOVU8rbW01Ump1?=
 =?utf-8?B?WTVLc1ZIZmRKZWJXT1NwOWRndHZsMzFxM1ZycHRBRjNyOHpDVVgxdlRBZy8x?=
 =?utf-8?B?cGc3bE1JUjNCWFM3TEI4UHdGbkg1RFJxYnM3N0ZIU1ZLd2QvRVo5VWIxNG0z?=
 =?utf-8?B?aU8yZkJKWXYyQUluOHl0USs2VGNhVklUdHdJdm11RDY3bHlpQm5ySVBwZWxu?=
 =?utf-8?B?blZ1VG9aYjNsdThXMFJ5cjh0azRDQ3NSWkpBWE0xVy9SSllHajA0YXJkUloy?=
 =?utf-8?B?ZHpwSmMwdWFsN0pRby9VdkRRZU9EdE5MbTFqaW9ZbG1aa1Zwdmtra1BSREJl?=
 =?utf-8?B?ZmEwTTF3eW1ScVVXRjRac2pqZGtzcVltT2xOc3h6NnUvbFF1MHNzOE1zd2xM?=
 =?utf-8?B?TVJmcTlwTXNKT2dkM3JmVjR0SGVCR0pDVHFzamZKUUwzQXQ5SW9kUEdEUi9Q?=
 =?utf-8?B?elRzUHhMa1orbmlyRVhrT1BxcTZIZlJodWoybDU0aUIzNFo4MHZraUh4Qy9R?=
 =?utf-8?B?Q2dmSVZ3VHhFOFpYVEhrcDE5Y3cxVWw4WTVlcjZUUXVrK3JVRXlsbWp6K2E5?=
 =?utf-8?B?anFMKzVITDFaa21qMWlXZjEwYVg4M1NQem5vZFQ4WSszUFhSRmlWWDlpWWcz?=
 =?utf-8?B?bXRGSVVRMUVUK1U0VUFHYThNdU1CdFZIcys5ZGc4QkYwajZGSHhCUDNScXFP?=
 =?utf-8?B?aEZKS042b2xWaFdpZkRHamd6M1ZPN2QxSjhyNGtzWGk0K3JFUkMxa2tLalhU?=
 =?utf-8?Q?+TKUcVNq2O+7k2soSlHq3M8QW+XFv+TJ?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 09456440-951b-41bc-8629-08df63e18d8c
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 06:20:50.5734
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSZPR01MB8081

> Hi Jiaming,
>
> I tested your v2 alone on net, in an x86 KVM guest with KASAN and a force=
d
> virtnet_find_vqs() failure on restore, with and without XDP. Stats, a
> second suspend, link down, unbind and bind all work.
>
> Tested-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
>
> v6 of my series "virtio_net: restore the receive filters and XDP on resum=
e"
> touches the same code. If it goes in first, the diff below is what is lef=
t
> of your patch on top of it; feel free to use it. If yours goes in first, =
I
> will rebase.

Sure, thank you !

Mine is one small fix and you already tested it, so I'd like it to go in fi=
rst

And my v3 is posted:
https://lore.kernel.org/all/OS3PR01MB1025190F862B9F9BF43E20297E723A@OS3PR01=
MB10251.jpnprd01.prod.outlook.com/

> Thanks,
> Haishuang
>
> ---
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 19b9ac68d37a..6115cab14b4e 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -1514,7 +1514,7 @@ static int virtnet_xsk_wakeup(struct net_device *de=
v, u32 qid, u32 flag)
>  {
>  	struct virtnet_info *vi =3D netdev_priv(dev);
> =20
> -	if (!netif_running(dev))
> +	if (!netif_running(dev) || !netif_device_present(dev))
>  		return -ENETDOWN;
> =20
>  	if (qid >=3D vi->curr_queue_pairs)
> @@ -3628,6 +3628,10 @@ static bool virtnet_send_command_reply(struct virt=
net_info *vi, u8 class, u8 cmd
>  	/* Caller should know better */
>  	BUG_ON(!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_VQ));
> =20
> +	/* A restore failed */
> +	if (!vi->cvq)
> +		return false;
> +
>  	mutex_lock(&vi->cvq_lock);
>  	vi->ctrl->status =3D ~0;
>  	vi->ctrl->hdr.class =3D class;
> @@ -3876,6 +3880,9 @@ static int virtnet_close(struct net_device *dev)
>  	struct virtnet_info *vi =3D netdev_priv(dev);
>  	int i;
> =20
> +	if (!netif_device_present(dev))
> +		return 0;
> +
>  	/* Prevent the config change callback from changing carrier
>  	 * after close
>  	 */
> @@ -5905,6 +5912,11 @@ static int virtnet_restore_up(struct virtio_device=
 *vdev)
> =20
>  	if (netif_running(vi->dev))
>  		err =3D virtnet_open(vi->dev);
> +	else
> +		/* The device may have been closed while detached, leaving the
> +		 * queues stopped by detach. Attach only wakes a running device.
> +		 */
> +		netif_tx_start_all_queues(vi->dev);
>  	if (err) {
>  		rtnl_unlock();
>  		goto err_destroy_pools;
> @@ -6604,6 +6616,7 @@ static void virtnet_del_vqs(struct virtnet_info *vi=
)
>  	virtnet_clean_affinity(vi);
> =20
>  	vdev->config->del_vqs(vdev);
> +	vi->cvq =3D NULL;
>  }
> =20
>  /* How large should a single buffer be so a queue full of these can fit =
at
> @@ -7393,8 +7406,10 @@ static void remove_vq_common(struct virtnet_info *=
vi)
>  static void virtnet_remove(struct virtio_device *vdev)
>  {
>  	struct virtnet_info *vi =3D vdev->priv;
> +	bool frozen =3D !netif_device_present(vi->dev);
> =20
> -	virtnet_cpu_notif_remove(vi);
> +	if (!frozen)
> +		virtnet_cpu_notif_remove(vi);
> =20
>  	/* Make sure no work handler is accessing the device. */
>  	flush_work(&vi->config_work);
> @@ -7406,7 +7421,10 @@ static void virtnet_remove(struct virtio_device *v=
dev)
> =20
>  	net_failover_destroy(vi->failover);
> =20
> -	remove_vq_common(vi);
> +	if (frozen)
> +		virtio_reset_device(vdev);
> +	else
> +		remove_vq_common(vi);
>  	virtnet_free_queues(vi);
> =20
>  	free_netdev(vi->dev);
> @@ -7416,6 +7434,9 @@ static __maybe_unused int virtnet_freeze(struct vir=
tio_device *vdev)
>  {
>  	struct virtnet_info *vi =3D vdev->priv;
> =20
> +	if (!netif_device_present(vi->dev))
> +		return 0;
> +
>  	virtnet_cpu_notif_remove(vi);
>  	virtnet_freeze_down(vdev);
> =20
>
>
>
