Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798481117;
	b=lmpJq6xco1S+Xt4clMWx8KzHfVI+h/w12dy1BzVBPq//B13+EjfM1mFRdzhSolQchEri
	 A1cDJOzADlM/vJgrx9luCdyJwKH6fTDV+DM5yQVjqbfQ9dJBRC/grVHHhFL5y/8+GTxMS
	 mAcERmjIlS4p4sGy8nEsXCSPAQ8TqtAxeVgaAn9qFDI0xPN/U6A23c94RAKEvwEwGXsDk
	 Hb//u5xzI0Wqin4qktxfJOk+767HU6Yu67rWkt8MsCqT1SkfbsIJWU1Ei/IZK9PTJP6kh
	 /sa44BP+mygSmaU1F/EB9SDF1eHdSHmxjVDLDgoeSP81pcQNZk0UtVRWAHZ1FIXaRqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481117;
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
	bh=oLjGn2NrDd1p0jS3hRWMy2YeASF8XoCaoCb6kuwN5Xs=;
	b=tlQPVsSVRMLnQAjyyEt3tqRc37cxZMfE0auWWGTJGz7yPt/gV5g0crm9Yu+kcLUYG6DM
	 SWZuH1hv9av9/QurIqVRlIPHmwb6MK3zKgLjAZ0MCk+i2ALiuQZPK1gTHBm1QeLSxvJ5x
	 S6WtpMcOUd/W8R9mTIZcaJfQXWy4cHjYbne2DJeZ+NnItnKYYy412IfnSOwz7VqWBd7gQ
	 V2lW2+QAkVJSuKT8XxQnU84P6J+fzgldfbYFBB3vo2E5P0/PKNAQq84N3rlzz1zZ+OTot
	 eQKPn1DdZHz7a/FlgScGbj6Wht6c3b8sGnDbpRQgi3CXp9GqaBEGj2Di+eByDFZd5Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=RIeQLY0X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.6
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010006.outbound.protection.outlook.com [52.103.66.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E457606A335
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 18:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E457606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=RIeQLY0X
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ybt26TyZRypqDdrCbyqvtXdZMqe+MophySL7DguIEcdGngRzggkIrTqFxlJUOqpL260jj0aUwNSFeUu6GSGxyPJH0h6R1piySLU3qyM9b0U+HyZQ2jDSzxXg2WmbMTwGePY3BvVBrZ8Nt9K1JflKV/EA7aC9haN2bpcmRtD9T9aKPVnHHb2bPBzYcowyo1QYxoguUabXhYExGe0zUCfPmfse4IM7l8F0Dn6KBCftfX+qxTe0LNf4M+mOg2W1pQCiweldgi2HBK1zDm4PPcQvJc6eWOqpvQy90s5CBIw3SRm8Y5TMdDnF1B+d7j2BfaH+u8C4/sfLU9PP6V6CbrXfdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oLjGn2NrDd1p0jS3hRWMy2YeASF8XoCaoCb6kuwN5Xs=;
 b=ZluPQqpd3UVBsaoG8XsSM3OizMfVpjxLgcH1zYGgPKPEBqM18ut0xkB9Wqqum3i4xjTDdHA6p15UTueCn0Y0MpFJ58g6KZJ9989DzvF1RFo63tFwyVPcTVJnt/EXOpwbY8g//UqZjl+QxN/Vtpm6oB4rKL+ULJ5ekPSKK7TybSf0l0X6jmDNNpaE4s9gp5JZCaH27g82ohPnUz91XhizWOelYYp/h/5xO5cnDTybYSAvqWXGVmv7g+HP4UYK+GZCrzsrNIHProtUlVEygAwYeY74sUZU/1Zq/C3ndT/5SD5PZyuXnPjaZMa4GQN4TK12SvbrE8XsA1kkr+e55JyZYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oLjGn2NrDd1p0jS3hRWMy2YeASF8XoCaoCb6kuwN5Xs=;
 b=RIeQLY0XRM6XuzXVKQgkKb6sFNCpVDO4Vs0TGTbNBA+NAqLZ+lfNf1wQ70UeULD6qA5BVylQEnkPcuRyoZmhBLzW4XbsnKQHKXCFFwD6HsPd8wOG7cALPXv6FY9rjiD7mrQdmeB8rMBLaqZXkA/7Z16tHrr5PzGWHqjFOVG1FgWsjIsNV7bWSAurL5Mw51UcTcJf9ne1VaQQmRLYPvpLkuwsf3W0U1rNPPPH+gWB42czfJ/MXtPJC2Yak1+otEbddO4EmaodUeyQPsMagh1PU6DNU/aEx+BP5mDHxlMIbREXOPyUBXKljh8H+X8+Vhbr6L48WK3/+xeGOswznqveTg==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OS9PR01MB292188.jpnprd01.prod.outlook.com (2603:1096:604:545::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Mon, 28 Dec
 2026 18:05:13 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 18:05:12 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH net] vhost_net: do not busy poll a virtqueue without a backend
Message-ID:
 <OS3PR01MB102518CC4E72478B7D38C38DCE722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "=?utf-8?Q?=C3=96mer_Mete_Kaya?=" <omermetekaya0@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>, 
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, 
	<netdev@vger.kernel.org>
In-Reply-To: <20261228140258.290752-1-omermetekaya0@gmail.com>
References: <20261228140258.290752-1-omermetekaya0@gmail.com>
Date: Mon, 28 Dec 2026 18:05:09 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SL2P216CA0128.KORP216.PROD.OUTLOOK.COM (2603:1096:101:1::7)
 To OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <e6b9c906-f790-416f-ba91-2f8d476de1a2@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OS9PR01MB292188:EE_
X-MS-Office365-Filtering-Correlation-Id: cc9683dd-b7ae-478e-672f-08df650d1e29
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|13031999006|19110799012|41001999006|15080799012|25010399006|23021999003|55001999006|25031999004|24021099003|6090799003|22091999003|5072599009|24121999003|51005399006|8060799015|261223233016899003|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?ZVlGd2tuU3hWVkM2Znh5ZVMrWVE3bml1RGhvNjJacmJ4Y0pMUExteHEycFps?=
 =?utf-8?B?cUVwQ3ZNVjZ4TFJ2QU0yS3VzL3ZNZ08vWXJqTmRiS3hNSWZwY2t3ei9aejNq?=
 =?utf-8?B?WEJ4ZzRUQmVIc2ZkeHFSMkdhUXhlblJWVjhBaWhCY1RwS3FZNENnWElSRGx3?=
 =?utf-8?B?NktnZjhkbHZBYVJOb05Vc2dKWVd5U042QmtWeGhlNi94MWNEN1VFa1VJTkZC?=
 =?utf-8?B?MmhGMVVsNkt2UDBHczh5VUNRclhKazdDMnVFWnhNbjI3UnVvVFlEZmFOSyta?=
 =?utf-8?B?L3ltNmpITXFWdVF6NG5uM1A1YWFOL1Awa2ljRzlYM1BJVU5EZWxiWDFtVHIz?=
 =?utf-8?B?dUZwRmI5clZhQWpva0U4aVJvVmNveEh5RlJMZ3BJWnpEQ29DUzdLQm5kUXlN?=
 =?utf-8?B?UmdmREllN2ZNd2xsdEZOMkFYTzZZV1QwRHRUQTVic3k3MkVhL0JSWHF1aUJS?=
 =?utf-8?B?OEFjZ0lsV1AyRmpVVGhBamZ4WWhiNmhDY3NwYWhTbmhiTUc2emdzRkFWaWJP?=
 =?utf-8?B?d0E3SmIwbktDUUpxd0FOc2xGbEp5bTdldnpQMXJmUnM2UVVOQnFiUkduQkVp?=
 =?utf-8?B?N2FQbHRISE1wSlBXRlp6amxNQTNJd2R4ZW5iZnRHMGpVUk9wcVNGT3pQUlZy?=
 =?utf-8?B?MDF0OWFYdnZNS2Qxa0E0ZUtsMlRwSWcyaWRYNlM5bmxia28vV0hyajJSK0V6?=
 =?utf-8?B?ZHNyeFZWKys1dUd1NzNvOXBadm5iblQweG9hOFJrNmo4aEduWFJNa0FMZWN3?=
 =?utf-8?B?WTNFd0V0TlpUSmQvR2ZvejYvZkFvVjBGanpmVEErWElhajU3Y29rOXI1ZXY2?=
 =?utf-8?B?R09kSXQvR3FQTWI3a1piQWZhYzF1YnliUE5leE9nQlFiWDFrRlVUeDRHb2xM?=
 =?utf-8?B?MWliWjhpT3hLeDdzajVHdWFoeXh1Sm00c2RFeWRBWDgveVdObitoWDNBTGRQ?=
 =?utf-8?B?WmUzeXdvS1o0eTQ2NGdYVE9kTEcyNVlDKzl0T2V3TXpPdkpIYXJVTm1iQVdG?=
 =?utf-8?B?UERmaWxxanZaOEZnY0VNQnE0UFlhcHA4MFRjQXRwNHBHS1libS9hdys4RWRM?=
 =?utf-8?B?TjVZQjlRT29FTFVuT1N6SHF5ZkczY0dTSDdTcGE3NVFTcmc0SEZBSnJuVDhL?=
 =?utf-8?B?S05EOXo0eVBDWGg2bGhUSkZITFJROTJYOEh5Ny9XZXhvQkVseExZaDlPWVp5?=
 =?utf-8?B?TkVIcUd0ZktnbHNiVUNTdjNyY0FOS2w5eUF4REM2N205d01IdVBxTkZIM3JP?=
 =?utf-8?B?a1dkNWs0d3JHZE1mb2VDRFJybTJBVDJmZ1lzWGtyTWp0Q1dUV1NkTlh5c05w?=
 =?utf-8?B?QzdXdzdZYWR6Uml6SEtONmRucVNFRUlVRDliSGVuT0MxSXpNTThqcWNxSFkr?=
 =?utf-8?B?Ym9lYURmQUpKekVsbU1Wa3J4S3R3bFNyeVFiUGJvc21obGt1OUdkMHlvZ2tv?=
 =?utf-8?B?aExnZXljZ2NvY0tYY3RZaU8yR0xNSUZNbHY0ZUc5aHlLNG5yTTFVN283NVdr?=
 =?utf-8?B?VDhWdWtBcTNKVU0raU9rNlNqVTJMN3U1c0ZvN1FUTEFERHZZWHExcEVSTmJa?=
 =?utf-8?Q?wEdRWlkpmS44ScYDs4kPbzyR0=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WTdwQmlBdDFaU2pCT3FZZ2RPbTZhbzMwb2d6ZmVYSWtVRzA1ZU5IYlVaRmRH?=
 =?utf-8?B?QXEvSEhpZDYvVjhYNEQvUkk2Y2l3S1FGYzYyejUranExS1l3U05rRXVzaFJS?=
 =?utf-8?B?cVRrOThTTGgyRWxGRkdJTDdaL3VEWUxjempmaHczWk95TDJTWHV5S2ZTS0Yz?=
 =?utf-8?B?ayt3M1dRMEZZVUNCN0Vmelo0N1BxOVF4WVJtSXNvbFZ5Z0x0QzZsM0hoZUhl?=
 =?utf-8?B?R2RtcmxWTkh2eld2V1JsWVlkZEJuTHlJeFhQSEwzSkZNb1AxeHpWTmVaZDl4?=
 =?utf-8?B?UnVndEQyYVovVCtZU1d3ZGZkQ1g3enNzVlBrMTZpd0g1eHR1UzRHZXdraEVT?=
 =?utf-8?B?WmFBdlUyWUZQSE94QmF3U3dRcTVqRERxeVNQTjc5MTNTaXIwNnlCcXE3M1ZC?=
 =?utf-8?B?ZEs3bkpmVitncWw5ME9FdldwYURRcC9QYlFUWXZHSUNsYjR4dUVSR3RGOEQ1?=
 =?utf-8?B?dFRvRDA3WGJUMVVWL3RpdnpURXVxMXRMS1JBNVlKWUtMUGd6WGhNdWkzNFlh?=
 =?utf-8?B?Y3hEbGtpMnpQbEt5ajI1RHh4QWE1aStDNXVkRloxNm9PVmhHcEd5MVZTZVpU?=
 =?utf-8?B?VVhZWG1lSTNQVnY0dVh1UzVUcFloR2krWnBKRHFmZEZQMVZ5cTJDSU9hZmpT?=
 =?utf-8?B?YkNSQnVVOHFneXpIU1RNbkxMZmZDS2dyb3ZSWWcwQ3pUOXRBTVRnR1NNMFFF?=
 =?utf-8?B?T29PRGxZZG9YbGRFNHVyS3FkbDZhVHJvL2NmaEdJUlJURjNUNnl6Yk54MTRK?=
 =?utf-8?B?anNWeVY3cjhvWnBYYVlldnFMRTQxVWpURVlXSHlVQ2tYQjB3eXgxaWhldWFB?=
 =?utf-8?B?eEVFRjkvNWRJbExjZWZOKzJQWEFRMDJpK3ZVRmJic2FwZ2k0SUxFN0hrK2hS?=
 =?utf-8?B?Qm4zUkVKOW5ZRklIT0NXUUNmc0ZZT2RaNzFZYVZnRmZZdGlhK1Rhelc5akxR?=
 =?utf-8?B?MVluQ01ZcnhyQXpFcEg1bEFaaHFhOXJqREJWMUlZQnBZQkVWQWh6NklLaHNC?=
 =?utf-8?B?bk1kT1VkUGJUbGJlS1RNQjMzNzFRVURqRGUxaWRPNWpnbG1OOVFvTWUrSWlj?=
 =?utf-8?B?NllnZ29WSy9kUExQc3NobHE5SzEvaVA4N0MxZWVVVEs3RFNORDRkcnRoWnAx?=
 =?utf-8?B?NWpTaU5MclpVVWE1VkhuRmNiL2NldXpqRSttcUtHZWZPUGVhVjNBeW9XR2FL?=
 =?utf-8?B?YVlvb1FwQjBsR0ZRNnFXNVk2VXlmVFl3eE5jZE5YNDhXbHJGczlXSHlTZXd0?=
 =?utf-8?B?K2FQYmMxK09TbmJQM3B1OHZVSXVQMkYzazdac2JhRmFqOWRJZGJ2RlhEbkRa?=
 =?utf-8?B?azBoclpEcEYyMEc0b1BTemZjaFJKSjQwZGx6YzR2dXR6b09PTkRTeWp5dzhp?=
 =?utf-8?B?b2JRWHdrcjd4Q3ZLODNJbldaN1cyZVc4aHZnOVJqN2x3cTlKcVNQQVN5OE1p?=
 =?utf-8?B?NjNFMk1YRW50S1grWG5DQXQ0dDFHbzVoWmFQcm1MQXRQZ1hpV293NjN0YmtU?=
 =?utf-8?B?dWwzdFVXVjJwN3laSzNEN1MrQWRoajRhMFd4K1VNTVVKU1p5Y2Z2Z2MraTkr?=
 =?utf-8?B?SmJGTzFJbVI4dE5kckRab25SeFVmOVNGYldhWUpTUWxEWkZqckZZNko4QXJ0?=
 =?utf-8?B?b1RXSzFMYTMwTncxU3V0SG5RbkFIY2tFYnJRN0NUeUQzQW9WOGpqY3o0bU8w?=
 =?utf-8?B?OGl1dGdGTS8yMEp5V0s1MUdGeGZueDEwYWRQcEJSMjB2dFJ4eVZkZkVDV1Nv?=
 =?utf-8?B?UklXZjVjZWhGdlV0SE9Xa1lZM0YwNUs0eFNjZzZ3WFVPNGY4a3lwaUtuK1Qz?=
 =?utf-8?B?RXFzNkVTakFDYWNGRER6S3BuR1dhQlZ6bUhtMWdpWmg2c3UxNmVrWHpyVDJ2?=
 =?utf-8?B?b0V1d3VsUTBndTcvWFB0US80ZWVkdW0weEM3NktUOWZ2R2U3Y0NOMW00Sngw?=
 =?utf-8?Q?c4T53l3zuv/Z4IVel34itycpSWhRbJFx?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: cc9683dd-b7ae-478e-672f-08df650d1e29
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 18:05:12.7449
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB292188

> vhost_net_busy_poll() disables and enables notifications on the paired
> virtqueue without checking that it has a backend. The ring addresses are
> only validated when a backend is set, so vhost can write to a ring that
> is not in use or was never validated.
>
> Skip busy polling if the paired virtqueue has no backend.

Does this mean that when the paired queue has no backend, we also skip busy=
 polling the current queue?

Is this an intentional trade-off? It could potentially increase latency for=
 certain workloads.

Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>

> Found by Sashiko. Reproduced in QEMU with a backend on
> the TX queue only: used->flags of the idle RX ring is overwritten without
> this patch and stays untouched with it.
>
> Fixes: 030881372460 ("vhost_net: basic polling support")
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>
> ---
>  drivers/vhost/net.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 2adfe3678f76..0be4981a344d 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -566,6 +566,11 @@ static void vhost_net_busy_poll(struct vhost_net *ne=
t,
>  	if (!mutex_trylock(&vq->mutex))
>  		return;
> =20
> +	if (!vhost_vq_get_backend(vq)) {
> +		mutex_unlock(&vq->mutex);
> +		return;
> +	}
> +
>  	vhost_disable_notify(&net->dev, vq);
>  	sock =3D vhost_vq_get_backend(rvq);
> =20
> --=20
> 2.43.0
>
>
