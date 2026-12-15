Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330582;
	b=IAtw2axVuFSSOOzFq4li/I70cJtAhmCvoLgLdslcUNMLgIAnrsw/GdI/+i/ZuD14wKY0
	 Y0ILBklr3viotMYNf7s0RJxe7pGX3byTJN+jlsQt4dmvTsK43TZ8p6cUdxDmLEKdGqIqP
	 I37m+JLaY1ce2hn82+dQFxdEZ9wmHiNy9rTyPuRPGO2ZW4mZ7EGBa0dP9ZQWcnsq1B+xG
	 m3W0Ru7VcVsT1q2YeuqMw/K0t51GWD9DKN6VjpQ4EX92iTucPnxb5xrJfMUCqOriUkiWq
	 Qii1NYtVlUWL7bIAEvCJSYDo1vT/FZafhiuqCvRhCrdkphwQkci//igE6dg66hbo0ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330582;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:Date:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=EeotcHHMl36L8QuhXpiYCXWhjmFCSpksBYxVESuaayM=;
	b=DbGKVhzIg40+jycvCOPhUAoKgeHr1dlwRgSqTyYcA/R22GEIBYufQDMXYrNTnLaX1iUH
	 kyyGF1VKubRrvmBUTYFq2b/eYZ5kuVkkXuyFjpdtrKzwhSDXOp0jYv7FbcQX3+XN7uuwz
	 0+h88KgGBe94IsQQh6Nyd7QIjrglrnyQO5hetNDV/kDMX5iqtst1sAUcmMhNwRxp7xMJv
	 tdUCEJ9zarj0IQGnQOj66LHJ7+bW4BHahB2VGPVN+UoibIvuvJQhD5O6DZSnwyBPFKYoy
	 VmNQBNV1xTmkwfOKQ3ZqRGWJurR0gRVhwaM46RKRi2LCx4j6jvkjJPRWmwvQYRCo7cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=TkSJURS2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.0
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010000.outbound.protection.outlook.com [52.103.66.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D517606A337
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 10:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D517606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=TkSJURS2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wEFNzzd497KuhTHqmJ5HfAPV/jSTe7UDBXDwc21yWioMHfmQnh79h9vRbd35aebGrR2NJ0ZewOB3MXoitd0pq45R7Jm+kQ3zCCf6kX3i0rRNV0ga9L+xpUVhMkvWKROmJy2lazI5zeY+x8Dy0BekKjAJ/HhPOzupZuarJsNpls7FYUds/5dAkgoI5/T/0blomGh8zgfJl8c1b+Y/k4PQqDJVkU/5ujkd0p/LsX2KhZzZ3VcrL80A9iLqTvzp5SDgQw0FMiGA1hd3SDBtwg60ek0398md7GZENYVXaCtQhrXPB7tgbLxzjFADhw9CLfRXa9bbr/L2Oy8cVYd4/1V4jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EeotcHHMl36L8QuhXpiYCXWhjmFCSpksBYxVESuaayM=;
 b=LvgY1jJ36watx5fS637ZphSfyYyA1Et9hIv34KdaB3kY1LgIxAw9cPwcqcBIpIWAVqeAfN6RiqM9cSJz/PA58FmONzkIohdY7Y7xHMTOpJL6heV/vW5VfHsUr1pWgJFH2SqLf/qmVr5YkII6CQL3e2BbStiU4m9E/NkPc5kkV2eieyPc6eYAAwz0yohDck5ijP4M8C2PKxvzpou1lYGU0raihmPAh4i62juZwwqTpsZD5PCnIJcfkO8e6VDH71iKkXlkt++pCzvVWrfBUved+8D6hdsCjRsQyclnYVtiGeYEH8VE9SNWxO3wrhaYqZvylaGuzbssIjuGyAIa4HOrjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EeotcHHMl36L8QuhXpiYCXWhjmFCSpksBYxVESuaayM=;
 b=TkSJURS2iIHxt3FHgcb3NMX6veWmPdk8nZx8GNPIus0ldy5Vh9rGdze5IYoxFx4sSo1GmrrcYN/plI7JQljrkkOlcuFe/b5poMFkgXUJDB7un/XVuF3z6KJEdz87TV6NA+a7fQS4NBbp6bytRdFQaFIKeBn4w8OlHk8WHM1Oj7fb3U/n5n8zjwYzFxLVKn3m+W/7LoHI8HQD+tgVdK0HnEhNUTpUTxFwF/kOXbXTMLmr5FIAD0sxcBjyNOxhz4By4KXcE5FgOSYe+77nNr+PkmPZAsUeV3ajvzJos1RHC0/9f/VtiMicQ7X6ww+JFxP/hayjrRoZhOUuvHeL2Hz2bw==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OS9PR01MB16978.jpnprd01.prod.outlook.com (2603:1096:604:40d::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 10:29:32 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:29:26 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: [RFC] virtio: what should freeze() guarantee if restore fails?
Message-ID:
 <OS3PR01MB10251C014940337C397CE8A51E75F2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>
Cc: "Xuan Zhuo" <xuanzhuo@linux.alibaba.com>, 
	"Stefano Garzarella" <sgarzare@redhat.com>, 
	<virtualization@lists.linux.dev>, <linux-kernel@vger.kernel.org>, 
	<linux-pm@vger.kernel.org>
Date: Tue, 15 Dec 2026 10:29:21 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0021.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:a::11) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <2c647fed-fadf-4a2f-b076-cc4c1459bb78@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OS9PR01MB16978:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f1d8c04-4bff-4c24-b5d8-08df5a964acb
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5062599005|6090799003|24021099003|23021999003|55001999006|15080799012|25031999004|24121999003|22091999003|5072599009|25010399006|4140399003|51005399006|8060799015|19110799012|3412199025|4302099013|440099028|12091999003|1602099012|10035399007|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?NWRXS21VcHRLbXRVVUV3RnN3dnRucVlKWEJydGsyMyswM2xQVU85Y0trVU03?=
 =?utf-8?B?dzhpQWoxYzNwZm9TVngrZ0duSDl4amtaUHdlRnE5ZElSWmRhRU1WZlhWU0da?=
 =?utf-8?B?Q1VnWUJSd0NHV3pHVjJYcHBDR1E1UjZwUUUwK0NZMW5zdlV6a2pCN0dEcGhn?=
 =?utf-8?B?eG1ySVcwMGtaVXRVQ1FNL21qRUV3UEZzck4rZ3NPTkhOTFNWWTFtU3piN2p0?=
 =?utf-8?B?V3RnSjduZHBHdXEwa1lLNk0rZmpGRDlUcGVIMUdMQ1hrWHE3TTIzWEY5cTYw?=
 =?utf-8?B?WmpFUnNndk16ZkROR1ZLR0pDeGNLeG1HVmRWMnkvQ0d4WWxwcXl6QTBuYXJp?=
 =?utf-8?B?ZElnQy9Dc1JRN2xQM29nTm80M2E2SWRDZ2RsQTBmMElTRnhWVmN0MVduQ1dw?=
 =?utf-8?B?ZWs1NWUwb1lWeHVaaSsyTEoram85MXBjRkMvckNwcHJyTlJQY0wxTzNqdEhH?=
 =?utf-8?B?UDdtN3NUbER4TGRseFg0TVJsc3RSWXhQblpsMC9SM0hWeU1GdHVPcFlYVEJ4?=
 =?utf-8?B?czZvTFU5bEs1ZndwZnE0azBnSXNHNTk3alBqcUZ0OW1LT1JYKzNrRVYrRHd0?=
 =?utf-8?B?UkdHNldJOUFFbEdjNGxwK2V5M3Byc3Bib0tNYlRtcG9qSSs3anBuS3NUSnZ0?=
 =?utf-8?B?VjdDVlNwbHlVMjJ5eDVHUkZ5ZWVKRXZQYmpqdlA1a1ROS0NCVUNpdW1VTWpn?=
 =?utf-8?B?NFFrNk1VQ2tMdDdvYTdJVW1qck10YUlrK2p4Qng3VDcwTVJveHV2WmllcDRn?=
 =?utf-8?B?WEZIUmhuMXd0TlhYV1pBSTJialloY21iN2w4U3RCNXQ1WnI2ZEZYNy9UdXpY?=
 =?utf-8?B?MlVzSHBoZERaV1htdW1jM21zWXdUVHJ4MmU3c2QrUU4yL21lL2ZDM1Nyd0Qy?=
 =?utf-8?B?eGRTZE5ZNkZIRTlrRkxBRVZqeFFxWGhJWnY4MkI0Mm9YbzUxUlV2VGJoOWl1?=
 =?utf-8?B?eER0TVNtQVJPby9NbDlpWitkcXQrZm45eStKejNqSHBwZVFjRTdmLzMvdXFs?=
 =?utf-8?B?NVJGY3FCOXZJZDRDTUZ5SU1SV3AwN3NwcUtsSWxhb0d0OVNQT0grSFphZXV2?=
 =?utf-8?B?aUdRNEtiN0lJTVgveTRMNjk4MFdha2QzeFdIYjRZRDV5UFBjaGtvMkExd0Q2?=
 =?utf-8?B?MTJvdzgvNmlkUmdnS0lEcXg2RjhkY3hWb1BhaWZiVVVaYjRZZnNxRFduaXBK?=
 =?utf-8?B?WUk0eUdlbU5RUEdrQXprMmg4ajV0cHg5YithMEtWSmIvbzljTW9tNXNvaUdM?=
 =?utf-8?B?SW1iT2taT2JQM05ZeHVrL2JQQTFSTGRCZkpVZ3VGNzEzQjh0OHk3bXNiVEhI?=
 =?utf-8?B?NVhjUzQzZm1LSzBPdlZnWXUzbTlCMW04ZndUZWk2T3UzU0JKYndhMjdYYU8r?=
 =?utf-8?B?WDdFbUZOeVc4bnVVNXhrbWxIUlo1NVFzREhwWm1rTmFuNHEwdHZGckRpVWc1?=
 =?utf-8?B?NXhsODFubS9sZW5KUHdSQldnUGMrYzdscHhXOC9HemE1QTBxSHh3bWc5Qnlp?=
 =?utf-8?B?WmlDdXVHVW5TbFNRMG44V2Qrc0NieGJkbjNWek1KRnZ1cElvbzVualRDNmhu?=
 =?utf-8?Q?bjvdQuFI7C6XKm34tF7+LDdXzYVgHuEvGEzyUFEqhaFtud?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NnRDcFJiWFJkSFNzSXlMMkMvRHhjZnpqbU9Yajc4R0l0OHVXNUpVeXZsVWFj?=
 =?utf-8?B?MUNna0hFVUhMVkhYSFNLR01xQ3pvNEJnRUErekdkL045ZVF2bGwzR0U2K29m?=
 =?utf-8?B?cVNLS1hJSUpqTkpod3JXYTdSNzg4N3BkcW8zN1dwMUdZcjdqNGdsOWpWQ1VF?=
 =?utf-8?B?MXJDQW5xMkFFWlRVc1dwb3hBVzhDb2JFMlB5RENsQU41SW9xU0tzMHRjckVF?=
 =?utf-8?B?RWVKVG1pVnNSVXh2S3VVaVdyMCtCcHQwa0JuZTY4akNkM2k0UUc3OGRzS0ZK?=
 =?utf-8?B?NjJPeWVMajM1T01iWmpjYVdwQlF4WUZBZm03Z3UyeS9PQzhEN3pGZVNTcm9t?=
 =?utf-8?B?dUcxWndDY3pNZFRXOGNZQzRzMDlvYkN3b3I1N3hkcXFEQ29JVWRyVkN4aVFy?=
 =?utf-8?B?R2tIM3h1UW9lUmFGS0Q3ZTgrN0F0WTFPREl2M3dMQStRR0tobGl3U2FSb0xl?=
 =?utf-8?B?ZnZrM0RXSzJGUE1BU1dLSi8vK3dsVUpEeE9SQ3hXUUp3ZVZPV3ZkQWphTnlp?=
 =?utf-8?B?ZDVvZWVTS3JjUHliY1NpdlN5M1R1OFhOZk14cWZTR2h3LzA3TUFaaDlKNEQz?=
 =?utf-8?B?d2NvZnBpUFhzMVBwL0s1UzRnM3BjN2FEODFwWjJZSVhoSnNzZUVPT0UvdW14?=
 =?utf-8?B?UUdLVUVUd29IQlp4SjN4U1hpbVBDcWo0Ly9uNWdudDYwRDZLTVdJNy9SaE9x?=
 =?utf-8?B?YUhKNFdzUjBVdEN1TjJBRnBvSTBTcTE0b0hUSzV6RFM4OUxweExFb2pPSlVk?=
 =?utf-8?B?NCtuMXpjMXVBN3Erb1JMQjkrbUVKWWVZTXR2WkoyaE9HYUhaREprazU3NVk0?=
 =?utf-8?B?S0plYTBTU1VNNlZkT3Vqb0FZaUhRUDBiRFRyNld4VVNYYXV5NitMYklMbDV3?=
 =?utf-8?B?d1dqQ2lNc0p0TGJ1NEZ2VlhxdWhyTTBqRDhLaVJCN1BxdkYyQms1NjI1dXk3?=
 =?utf-8?B?U2c0bCtCUHZYNXdYaWJoeUc4NHJ4UFZwM0V3ellDQ1VSR1hKZkF0RkVKaENZ?=
 =?utf-8?B?dXRXVDRrYjA2TWI2SjJ0WjdXZzM5c2N6MlI5NkY4d0tqa20rTVc0VGtwa0dz?=
 =?utf-8?B?dURRWDJMWWd2b3JUdFJnR1FMNUx0aDlMQ05DTjRSeWcvNm5jVTE4cHdPWUQv?=
 =?utf-8?B?YU5FT3VvMXBJcnZ1MU8yVVk5eVNpYWNoYnNDOE1NTjJwWlhLZE9ZZmdYWW5v?=
 =?utf-8?B?NnNkdlhwekltMlpzQkpYbElmUXZqemN5NS92THNqMzYxQTlvalF1T2VRa2wy?=
 =?utf-8?B?Uzl5TEg3V3RYR3M5T292aHYrYXdnOWtJUEI0UUtHV0lIc2drcnZvemRXTmFp?=
 =?utf-8?B?b2lSanBKbUhEYUhTaVRsOGMySm5UWCtWRTUrT3cyVFlQak1mbWdRK1gxaW5W?=
 =?utf-8?B?MW5ZcGFnUHpUMHZQemRKTHp0ZzdjV2x1U3ZKdnhvWHcxZzhzUjdMbHZuVURS?=
 =?utf-8?B?eCtSeXFHNkdhU0h5YVFzemlUcEVmR29zamZ6NVVyMHRBOHJoeEVmWHU1UDZC?=
 =?utf-8?B?Z0V2SytTWFBKMnBDOVVrODJONFF6Y2FrbnNUeXhwYS9wYTRmNU0raWhiZFdJ?=
 =?utf-8?B?Yjd3YjRISGJ5QWpscHRwUi9ITWdSS1U3OUI0a28rcGFnTHNPalpwVXdFMklE?=
 =?utf-8?B?aW1mUlErYU5VOEtXb3JxSGJ1ZFh2WlkrWDFzbHVwRTdqNzExMXhxOHBlUkR0?=
 =?utf-8?B?UTY3a3cyY2p4K2Y2MTcyOVJpQTV6Zjc1eEVGUTZhMTZJcys1aTFQUFBGZGhK?=
 =?utf-8?B?b2ZSTmpaKzgxbzZnZXYxL05TYlh5Sm44Y2VmQlVNWk5jL3p3TFVNaiswTlNS?=
 =?utf-8?B?eFRqWFE5OG8wOFpBOWdwVy9LU0Z2eWcwY0ZEWE5ieU53dEdCd3E3MGRKeWlY?=
 =?utf-8?Q?7wf+ZBfg/SQs9?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f1d8c04-4bff-4c24-b5d8-08df5a964acb
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:29:25.9852
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB16978


Hi,

Can we agree on a rule like this for virtio drivers?

  Once freeze() succeeds, the driver must handle another freeze() or
  remove() without restore() being called in between. The same holds
  after restore() fails.

While reviewing a virtio_console fix [1], I checked other drivers for
the same kind of bug and found one in virtio_net [2]. Others had
already hit it too. These bugs keep coming, and each fix has to work
out on its own what state the driver is in.

Many drivers free their virtqueues in freeze() and stay bound when
resume fails. Each one then guesses what a later freeze() or remove()
may touch, often from its own pointers. That guess can be wrong. For
example, vqs[] has no defined contents after a failed find_vqs() [3].
Related bugs have come up in at least eight drivers, listed below.

Today struct virtio_driver only says freeze() and restore() are called
on suspend and resume.

restore() may never be called. The PM core keeps going after resume
errors. On PCI, pci_enable_device() can fail before virtio core gets
control.

Does this match what you expect from virtio drivers? If so, I'd start
by documenting it in struct virtio_driver, with virtio_input as an
example. Is there any part of it the core should enforce?

Related fixes and discussions:

  virtio_blk      0739c2c6a015
  vsock           2a24ba1694f1
  virtio-rng      0f7bf47f5a0c
  virtio_rtc      548d2208455f
  virtio_input    [4]
  virtio_console  [1]
  virtio_net      [2]
  virtio_can      [3]

[1] https://lore.kernel.org/all/20261211042721.28865-1-physicalmtea@gmail.c=
om/
[2] https://lore.kernel.org/all/OS3PR01MB10251117FA7F17F9A35C844D4E7512@OS3=
PR01MB10251.jpnprd01.prod.outlook.com/
[3] https://lore.kernel.org/all/20261208191342-mutt-send-email-mst@kernel.o=
rg/
[4] https://lore.kernel.org/all/20261203012445.1202-1-zhaimingbing@cmss.chi=
namobile.com/

