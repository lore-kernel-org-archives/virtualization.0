Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798436039;
	b=TTLHVerObWhlSHE4Kui4Xa/tJkLm+TUv+HZwvU/5i0sTwlW6CuftN9e7W4kL2C7TkqTm
	 b/4aGjNDYPcsPT4gB1g1P6MMHop4fbICcMhVQRshJ7RsM4dbrsS105U1EnM2iornQJ6fk
	 hc0lYjwn+bSbmON25Mn00tfB6/5RvetFfIrBfDclWSeUDGokMJfl7cLIY+0euhmc7hyIz
	 GJdkMZrgQoPITGIg+Ojf3FO/5lrLV1X0ro5amyDzGC0qvBzvh7KLWl+lwvavJhf5iMP6h
	 SGpr6ajK8CiBQQKXDUUjxlKdALufZbs+TY1yEng7aMUjwQena3X8Nr+Ulqs6tsqdqxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436039;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis;
	bh=M6Sry5Gj01hvWG22ZzGE4dYxSSOcxAI7w34RRFlxEIQ=;
	b=a2EDi34bT8vuFNgbkJnVrDn2YqnYe9GuqhYx78KyUaTAOatlnXCLCP0wgyykoPHokDf7
	 fTvvgMuYvBDkzX3xbnPDyzoIE6McqgmWNeHFeLBDmHjAJXOqS4iX8MyRkPsWIGF9/wPqA
	 kdlid2qsd2NqpMJjiHeniK1mdRG/DtmIsr6NvPyqC1EISAHt8wX3+yhUknBrCXgHMY5W0
	 R829Y9SF11bQk2r7UBy9MPDjufWeFaZXohUybvfwzG2gL4HIC58yVEyfQs6XLzlu0VwLQ
	 dE7xEE5292zsXiFI925KtXox1bMF5QmA5a2ME8BM9+VNpXl1iA3ZuL62Z7D36QfJ71A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=V46+nxpj;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=zp8h0gAQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DA8606A31F;
	Mon, 28 Dec 2026 05:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84DA8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=V46+nxpj;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=zp8h0gAQ
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS4L1TV2093414;
	Mon, 28 Dec 2026 05:33:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=M6Sry5Gj01hvWG22ZzGE4dYxSSOcxAI7w34RRFlxEIQ=; b=
	V46+nxpji2im19Ts/+UqSTIEj8WUGsQmXsSQVLxUzVoqe6/PTGaozxUV32qPOHrm
	PIqHCkjF580Xp9+/DkOCY8BZ9b51sqNMI8CneCGINqBp9pwz3IJOETFCsI4lRznj
	LDGBWrrQ94FXPxThLC3NGEPbD9eQ1JURPG3ET+7TwHkOoG1BRa6iaPIvDmT7pFf0
	3ArOM+iph4iO+qh4ZA/mYmdc4hHp2FNSOc3Hjszhp7YbZe7zmGKhSL0+fGi3A1Nw
	H/qa9eis69A604VvDIm7Ga5TtBFfqXpS0BYXR2aA0CO3AeTYX/8aZqi1Y/I/QUxC
	CrIUV8HSKPgk0J4Ft5G1Wg==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt5mbh6rn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Mon, 28 Dec 2026 05:33:50 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS5CkZr3323970;
	Mon, 28 Dec 2026 05:33:49 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013054.outbound.protection.outlook.com [40.93.201.54])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4juhe18a1c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 05:33:49 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qoFYb/tVBcb4FsWN3QZLaDbvku+SOUG7Ord9I6YN+T7qcUFb1DHI9jfPyvFN9siqIokZlZv1CfwkujXzM0QUDQ0jYgFLA1cFpNgKpUdWSC/6xXTSSDxrOqfadM+aSaABe6sUhbytj0YDCqFMZmDFRcQ8Tz4VHtSG8049htAGUkMsvdRyxJZlfnlRRzSjItir21D1oFLPgSz/kbx4XV5Ph2UKqP+1Kn/+TdrRqABLv3jkmM51DAP32h3lrjtEwyT1e2vs3jacv5nqtrt8aYgVNfV/QRySuVvs1KzZoVCdbUqzQ4ovQUu7L+3AREpT+eznvXsokggW0b9DgELyCUIspg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M6Sry5Gj01hvWG22ZzGE4dYxSSOcxAI7w34RRFlxEIQ=;
 b=qdw3Y2mAE5YjvMEdIqm3nlvdEWZl2pEsh8nbGBZuiJAucYrrCNUTANGsfnbj3IxFlQVRUOrLPai3lj0B93xyg4SvkPYrDGaZYhfnqcjLghDs2mrTTfGiScIUSyY3mrq+mdzRfFyE//fOXhcWtbUEKmmaeKHvZoeZZCuwkFTGJ/CoE23R0tO8d7RBJ4tlarp5bUTDYjZ+MppDXjVHMlct3PJM/OPCCKuJ7pH0KtDQwq0JfO8LP0zO43qomhHRYpdun6sdkfTMIEmtnrPzpEtcrXBGHhooGL7tZe5knRYUBEajpTRcPI5BZ75bduCe/kWeFBtuVuv5tuMx4TSJHP6cSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M6Sry5Gj01hvWG22ZzGE4dYxSSOcxAI7w34RRFlxEIQ=;
 b=zp8h0gAQ6drNsekvaZGsmKLWhyPqGy4bqxrZWqMgY/wAMxizQ+BqgHS+tpVscDvlW3ERmsbbD7gX5adoxj7NnJxymH8GKtS+erRusT29scKRQCQHHQ1MkfFG1FVC9gHU40DiurELmhR32qjRbMJKp9IHkriLjzAsWMkssr2RGa0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from MW4PR10MB5838.namprd10.prod.outlook.com (2603:10b6:303:18e::15)
 by SA1PR10MB6367.namprd10.prod.outlook.com (2603:10b6:806:257::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 05:33:47 +0000
Received: from MW4PR10MB5838.namprd10.prod.outlook.com
 ([fe80::156:cd10:3aa:9372]) by MW4PR10MB5838.namprd10.prod.outlook.com
 ([fe80::156:cd10:3aa:9372%6]) with mapi id 15.21.0755.012; Mon, 28 Dec 2026
 05:33:46 +0000
Message-ID: <ae50be35-cc76-4060-aaab-69301216c092@oracle.com>
Date: Mon, 28 Dec 2026 11:03:36 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] selftests: virtio_net: require a random MAC after
 feature filtering
To: sashiko-reviews@lists.linux.dev, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
References: <20261226200121.1605345-1-harshit.m.mogalapalli@oracle.com>
 <sashiko-outbox-289779@kernel.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-289779@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN5PR01CA0006.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:261::13) To SJ0PR10MB5834.namprd10.prod.outlook.com
 (2603:10b6:a03:3ee::16)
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
X-MS-TrafficTypeDiagnostic: MW4PR10MB5838:EE_|SA1PR10MB6367:EE_
X-MS-Office365-Filtering-Correlation-Id: ee48ef1e-184f-4bb6-7d8d-08df64a42281
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|4143699003|56012099006|18002099003|22082099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Puy2pr9K2kRitoYbZSt3y9eN16ykFI/GnLyGZKxzJN6DTpG3ZTB452GqebmlNp8C+4u6Hy5EDQAL6FHgBy2hsFWJiqE4Fe52sUFctEYjzsNcwC6VfdeZnWZ3ip2gCFkUaRuNmaAmp1d08oL7nI61ztOqa8KUB6lPmjZd2UQ6bbk/IoPGZUA+QFAmKaQdsOlJZu7KytVQesGO3V/pe/Sm4uJpKyMcxzj002D+EeD45Y3dfUb86evkbWSgIgHHeVHJorh7OI3QUH5Ueb3QAuf9doUQJ/sMkFQyC5fHyyxLQOxkD5P8izIGkUS8/hyr05EW4IhiAP7TkYgrHYg5MJ7s6Rl00dSw6c9c1LZlVvMmvsrjgSNAVPG4emd8Akc9LmZ/mfVBwo4LNlNcfMl87qFF19vY1dpw1CPhJxFBwMjw61Lq8HjsV1v91vQo4iZV1wG3Zl4FwNj188jwhdbswan+kFJovipwUq5VTmA4foMXO9ZV+luXS2F/AD5mhNrMidhl1ICM+sp26WOjoOlmH1+wUQRRdkHsOkp1YZCn4dlt+E3zU16YfEPlbejhxqrkBagka7BUrU/14P8GIIeTXRZl00uVs/tVOOgWfMexqD/t7u7WRIBDpcFHLkhRYy3Ae6PZHXrSqT5NOnzANxnVDWDobYRWIuTR3jY0AV9NsQ6UXto=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR10MB5838.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(4143699003)(56012099006)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S2FyNm8vQjVwdHJ2L3lMWnRTcHBQUkRkQnpyWWFKbGdKZ0ZsV1JGNTNTUFZN?=
 =?utf-8?B?d3Nxd2lJQUJicXBDMDlvQms5ejVxT0hGeDNaNFFiY01UbEhQTlNKREllVk8v?=
 =?utf-8?B?V01BcFNCSm9zYTg1Vit3YlB4a2NBOWM2R1VFc1BSZ0tMWCtvYmNvRG5IcjI2?=
 =?utf-8?B?TjBDeHRrRS9tM0U0NkpCQkpXNkRhbTR2MVFoanM4VDNZOVlNaEdOYkUzT3FM?=
 =?utf-8?B?Wm5aNTV1ZE11c3YvbXcxT3VZY1NGZVZRUnlGODhNZ1ZmT0J2eSs2UlNWU2R6?=
 =?utf-8?B?R1EwS1ZHZm9lelVjYlo0TWFZeVdQSnovalV3blY2dWxmRDJJbDJRbGlDRVpH?=
 =?utf-8?B?cHlKUE5TQ3VzcUJJSUcwcFZxbTVnMytLU3BpcEphNjR1UHhwWWZZL1R0TTE5?=
 =?utf-8?B?dzFPbW1BeDVkWUt3YVRnWFl2RnFXSWFGYndZU2Jmd0xnbWxmTHN0VHpMSDhU?=
 =?utf-8?B?aEpiWTZQV2F5UEdXNmhWT08xSDZQR2c1OS9XRzd4KzIvZzhVTmQ5Qkh5UExR?=
 =?utf-8?B?UU55OXZuZGh1ZThOdG9hMWZiemZ5djJWSnRjWGdNSFNMeVJoR21yMGQzVStU?=
 =?utf-8?B?MkN0R0RSMXFuUlU0dEo1YTFGSlBtblBZbFJCWUdPSEdSN1JCbWp5OTkxa3Jo?=
 =?utf-8?B?eVVyVFFqYVpOUkxqSy8yMjFUek93Zk5IVllCR2RMTVFxbVRZamlwY1ZrajZ1?=
 =?utf-8?B?RXh0WjhMOWJ6ZFZ5VVJZdld3SG9aQk1wMXpGSmJ4dkFGVXgzL1plcVhpWmJ3?=
 =?utf-8?B?L1FVN0xEK1MxWTRNcHd1M05HVFNsKzVOVXdaSUp5c0hkTnUvaVFYM2lZTFFz?=
 =?utf-8?B?YW9Nb3JQeHFxRjR1L3FmcUFUQTJwYklwR0diUkZIVjlYYjQ0N05PdlpJMjZX?=
 =?utf-8?B?eFFNM3g5V3pEVlBYUVQyYnFVbUE0SUh1YzFJamdJbDlKZUZjL255RkR3RlVV?=
 =?utf-8?B?UFM3dG5QNDd6K1JlM1RtN2tLR2k4MWhLdHZ4WEkvaUkxSnA5V3FRdGFEMDFE?=
 =?utf-8?B?Mk56UENoZkJpbm1saUJnblcrRVVaTUxTRVlHS1lKWjVCVWdVRXp1d0hxQnZi?=
 =?utf-8?B?dHhWKzZEdnVyUlpndWwyMzZycWZpcm5kRG13OU91NXlPSUJHS1FQc1NpZzAw?=
 =?utf-8?B?aVRwVDhuaXN2RWVmS1RDdm1zSU9rY0wyMmFvdUVKbmVseXVuY0ZGcUx1cm1p?=
 =?utf-8?B?MmxoL3Vsalc3VFVEZ0M5ZndjM0g5VDZuUXVDM2JhOE1vVGpmN1N1djJZZE1l?=
 =?utf-8?B?R1p5K3pZR2hLNXozcnBnV1VqRTM4Y2VaUHFNL3NuRDdQUEc3WE4vS2hUam90?=
 =?utf-8?B?YlNINkl1aXhzbXpWR0VBOXNYcHJTZnF5K2d4Qm9ua3F1NXpselNBMnR0bWhy?=
 =?utf-8?B?QUpCT3hnOWhJYVVsbVJCWnUwMGE5MmNKZ2dWT0E3cENnWnd1OHE4NWI4akZE?=
 =?utf-8?B?dWZKNFMzTVdSTi9UL0pMRFcrbmdQbG1MS3NRVGdoUXgzMEN2QUxYUU1ZT3F4?=
 =?utf-8?B?c3hYbVZCVEZyd1lNbXBBM3lDMVp3M2Z5SHdZN0FScDRmTWxhaXdyVi9aQkFE?=
 =?utf-8?B?cGdkRzJWUnFhU0ZGMmVIMkhZSWN6M25UUHk1VW5nVUhHYk1nckNhdTg1L0FP?=
 =?utf-8?B?cDBudW1Bd2JzbzBNY1hVcndQbllEbjMycjhLRlRQN2gzVWtFREZnNGRKdXY2?=
 =?utf-8?B?OUlUaDNPUEo5WmN3YmlWa1p4bDYwMmI4cHI0NjR4OGkxSHJZdnBXVkNoTUdU?=
 =?utf-8?B?M0N6Q0hWc29ER0gyTGNGZ2tMWU1pREFZN2xCYkZLM1ZOd1JXZEZKWWpCWUR3?=
 =?utf-8?B?K3BuOXlCNnpjeTdnOUNuNjFyVmYvd2tvZmJ2YnBxdTNIK2s1RkU2ZnNhbXJP?=
 =?utf-8?B?V1lhbG9iVmVkTXZRVFp1M2txdjEwNXc4T1kvdW4yRVB4ejRtUjdpWThaaFlG?=
 =?utf-8?B?UlY4bHFUY2F3Qk5ydkFobXdPWStIamEyc0lnMkwrWVh0QitGeEJBV1diZDNC?=
 =?utf-8?B?dWNrdlM2SkNTanEwWU0rMDF4alhRRVFvRWZUK0ZJSHVWcnFOaGtOQlMwVXhx?=
 =?utf-8?B?LzY1ay9VbmZnWmtURHdGK01LcElxMjNWU3FMQUdyMi9JaWM2MEZNQktWQmFP?=
 =?utf-8?B?WTVtOXVOVjJTbTdOZTZsY0JobFR2Y3U4MDRXZWhQK0IzV3R3Vi96YnpQT0tO?=
 =?utf-8?B?NWkvNXU3N3lGeWlsaUp0dFJ4dWFibDVwWFk0Q1JJMkgwVDNiYXZ6a0VXcnp2?=
 =?utf-8?B?aWVZOUVsK0dUT3FRNUFnbXltNlVrOU1PcDdNYjVZcXhXU0xTeW1TVkR0WGdM?=
 =?utf-8?B?NUpTRXVmUW5WUkpTczNTdTZxZXhWL0dMSlNlRURoNlF2MkVxL1VlZHpKYkVO?=
 =?utf-8?Q?Wbgfhq8pAWPuM4E2TpQUApKM7I+IA85TMmXOP?=
X-Exchange-RoutingPolicyChecked:
	dQffxEMBCHeGsUzBQIlW4mxStPFPgxsTvTKzLtFHxLllkd27oZGs8Bs572W3eJAVdkBqoQ2gDeltymEPvnTICapbjLQgl5jeZP4HABQtCYxJ40ILVTUgXoBsWP0maHkmuvC+rHopGXy4V+q3+oH8Xb70otFwTMn1nVIb2WFqODXa0y5uJxaGhzW2A3DoFhcT1pKs1s7vm1G90ST7KWBXhXjzL/n4OBrCpiH0zrZjv+prA0kICGatrfgfXKSWj1NBHddAIwR1J3jds5HxDDJ7YyuqPOFDQUCyT+AREmHtfQwUVDHW7EtGRSLDfJdtReucO+EVhovsX7TfDkUP9IxArg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	ZHNAdeg9z9m3tKgOj0gtPqtboWbuZIidXUGO/IKfbrLu2kHsqgKPOc/7l25Do4sYrnmCG60c4Jvl2sMtAztON4kB4trq/vwV+5Tg6TkIsSbJFqPfiMfLZTtS2vJCSFNbJYspGOKLC1j4UVLc3qeB9O9+wJnpX6ryB72fFBEfHTKG9KAZLViukWy7f4bfittM2z408aPNyHgUm3K5hp062LMYNGTOF5nKrzeGJhIlYG7iK6pHoumk4axFb2ThjxLf8UXYbjNBAeTWSCMMuTVpGpVB2I/pJUiK9f7V3RaFuPRVzCdgePV5Is/Nrw2vK4oZz3jpo1qrFors4rXGLGnXqTOahTFF5efxBihechGV557/UUuJPQyHc+A6s/RPqvuAQeUsvuWkmWia6sRl+1CVQT4V1dyqVWX0RkWmKPZvyXBK0w+z6Cu+3ZuoTKl15Db2Q5xel++z6VSlTWUm48EByYZrKjw7j93zzcmO3cuGA3uL5ppib5PSZ7kev3HzeJk3hMSUqVTqk6FjjUMiVIZBd/4c0GO3pBlnwR1u5gpYATocwSpcnMuSwKtw/cPrXtot9A85LCG/ZBk/ndw5A3GW9Tnt8/XZnYnQUMfycnLKvaI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee48ef1e-184f-4bb6-7d8d-08df64a42281
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 05:33:46.5316
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qhJHn9MoNlaZYDDQAEvORb+XEk87XafRxXSzwL4XYccPMWXCKAwbzUwHGOM7Q02k1HfYuDWlYUcJdTSdtauzZiNj+GR6wkSB8OEASa+L9SEN1xGonFDoJheB7VnMzIzI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6367
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 malwarescore=0 mlxscore=0 suspectscore=0 phishscore=0 mlxlogscore=911
 spamscore=0 lowpriorityscore=0 adultscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280020
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX1HaQXe2rgqBC
 9M1PbAu+dj/1xsjriWmgqQWbcg1aMfs37UylOhGgj3XYpoABLpeL63jR0xsl0X4z9Oops5QKEIr
 pQEnTriG965KGNMZeOGya3Q4RVaLUIyCw45Wd5Y6xO/BGnuR55rNnAStdG16iRd5HW6Px8qhdBp
 Qnmt0v6dDClxXnuBKXnzvDVJZgPPLN83VTU7voVgUpmqxkkR4ClKFvHAeyVubdsxqh6PTpVL2Uy
 HkvTS7RKQr45shnIEUGDoFItSTAG1F6trM07U99B0ujeTTa+Ml4EowZtwyCYBW7Z/HEUNPGcXsL
 wKQA6J5keLgJL3n3NWiUxHVaQvTZirzwdeVgdOBLdkPF7H6Le8xTMN5LXdnKxfuCSLQZ9/2wUxa
 tjBfclxholXBxFbtQ+yuLW3uGhhPn84fVpbrpllbXrZDBrVnJ7NMO9RwfgUl+25/UeSdGAZHupj
 kX2P/0u+q9fOmsEhxJA==
X-Proofpoint-GUID: r36UOuntEfvSPpYDixQHy6gQe8HNLLKe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX6b+kjDqzzquj
 tatsorqWSw6esXeagdH9+LP8cWmGxcQiZSxdNlOfuZ1AufoystKyt2K6uis4+o6+HQkiQ1Fqej8
 XAA7M+Zdbl1DMedwBZ0MxBMU8ZBZniziqZvp1TUS/SI3lvB6ZKwA
X-Proofpoint-ORIG-GUID: r36UOuntEfvSPpYDixQHy6gQe8HNLLKe
X-Authority-Analysis: v=2.4 cv=W4itxhWk c=1 sm=1 tr=0 ts=6b31f4be b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=BqU2WV_vvsyTyxaotp0D:22 a=LbVVW6CFOgGVYgC_b1IA:9
 a=QEXdDO2ut3YA:10 a=WmVTiCyuxqgg3mnwYu6p:22

Hi,

...

>> grep -q 0 /sys/class/net/$h1/addr_assign_type
>> -	check_fail $? "Permanent address assign type for $h1 is set when F_MAC feature is filtered"
>> -	grep -q 0 /sys/class/net/$h2/addr_assign_type
>> -	check_fail $? "Permanent address assign type for $h2 is set when F_MAC feature is filtered"
>> +	grep -qx 1 /sys/class/net/$h1/addr_assign_type
>> +	check_err $? "Random address assign type for $h1 is not set when F_MAC feature is filtered"
>> +	grep -qx 1 /sys/class/net/$h2/addr_assign_type
>> +	check_err $? "Random address assign type for $h2 is not set when F_MAC feature is filtered"
> 
> [Severity: Medium]
> Can requiring addr_assign_type to be 1 break f_mac_test() on hosts running
> systemd-udevd with its default MACAddressPolicy=persistent?
> 
> When setup_prepare() rebinds the devices without VIRTIO_NET_F_MAC,
> virtnet_probe() sets NET_ADDR_RANDOM (1).  While wait_for_dev() waits for
> the interfaces, udev's net_setup_link programs a persistent MAC on them,
> which causes netif_set_mac_address() to set addr_assign_type to 3.
> 
> This regresses basic_features.sh on standard systemd hosts where it
> previously passed.  To reject unreadable attributes without failing under
> MACAddressPolicy=persistent, this could accept both 1 and 3 (for example
> with grep -Eqx '1|3').

Oh, thats right. Will send a v2.

thanks,
Harshit
> 

