Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797652301;
	b=yJA9X4WDzSThkZteedPrHlH/rx0rFnpHBcQK/7osMUbGbslSr8AnpXgj7oe9jX43VafU
	 ewg4Mng2sYJkqA3XDROT6oxTBVERfOuB7VPduNkDZpL89dOZuQ32InyBIQ0+3aj7C9f9p
	 W+BHjDf6ibB/nNWt6TScBV6oTHlumBGbRV53IzSfnj0bhszhty2nS2AsOJMRQqPZemP15
	 nUdG7UZw9qVfKljv28RApXxRBs2GLIedvHcW++dCE3f0HisTxmuygHKdFQ/yBDWLzl56T
	 ySbyx8E0G/XpP/gZtQULWXkGg+/hUFrpUlqcUgUPwX1rndq/uSVFRHlSH6WqOUlv96A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652301;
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
	bh=/EoHmzuXPXPk+5xiQ00J4sL6mtCLNYoAdRp9MxWaSSs=;
	b=hcJvgDK3BF81N5GKSk7fc4I2CYFp9jKwLl90yJZpVV8T9+8/Wigd8zmJ5f7utUvsfDsb
	 A8cNPCzIE1Dx044CaqQ5T2lypHtIxvCXumoYHzsTipfCg2THc6ApKSMwFkk46WwdawMt+
	 ZBIqgPClpPbPgg8xHGGZ5B1DsMtaniqRZmFSFgUQQtWENHyITfzcb5W2W8RKu9ptKYfzK
	 hMnQOscfc+ZfmBcNUCkQge7oLUwiXLZz36hpFo6DVI33LkW4MwtjDPFnOKpmjOwhosk+0
	 KLDTC6ZjvC4ZekPR0EKAG+e4NIuEz6T7G7f3QjNwF/D/FNFk4qVh250fbwbflOWv3Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=fEuK+Twx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.28
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011028.outbound.protection.outlook.com [52.103.43.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58287606A332
	for <virtualization@lists.linux.dev>; Sat, 19 Dec 2026 03:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58287606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=fEuK+Twx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uMTgYagHx2OOW2wgeSyF33K3AChqwgNF6DCg/hmwriQmd3C7znBLrV2wrzthW+AKw/RuEudlztwP9ibm7+F5u6WL4rXZ99jpRsvQxelokOI9EXFsb8cKgDJrKwez9h0F1IpXPOjZs3cx+mSNI/RaYAMGJNSZf/1IlNMdAsMsyd+kVQ+LOrQYGv4cxPtu6T33NOxgqAC+NjvVAhIsw6c6MqLa8nm1JeQ6PcYKaYG94O0R3tMl9AQLcxwpvZ8kUEUURhRcvph1m9jKCfiOe5y3FPvqhDdZxyf7k1BnvxIDdJGy0Y1Qb97C75TeLBGAUpPpmVnv++IDNgob4N5E8+EtzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/EoHmzuXPXPk+5xiQ00J4sL6mtCLNYoAdRp9MxWaSSs=;
 b=F2nsa8BGx4QoiyCkwHBD1PFGrJXhwM9nhop9vTZP2xKyYGK8K0sQyMlJeM51Dr7qblcFSku9xaNJF488UEv2N+GsJSR3vyKeLwgPKy0p+9MDL9q26a1bt3BR8NY+dji6dgjPHRdAbcjEjaRTu1rN/yPVphSdy6Jj4syf2/U8Qg1Rb4gr6BESbd6H0VPMHu51++ll9zJY7f6/2rvgqFP4RH8D7KTIkLjB5ZOhc/F8PIIKPBwX3L/jwQp9liWi28Oe8fVM0rYho8P0pQU6Qxe6XdbYIRDBmdLM2oh/kyAlvkkB5mA93b2z2DqJ3Yf0PAByvlumkadgeePlQRrF/B3LKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/EoHmzuXPXPk+5xiQ00J4sL6mtCLNYoAdRp9MxWaSSs=;
 b=fEuK+TwxtFru7NPb8BXbnF2AfgpHjf3Uc+vexoQmPR+zsG1TFY+z+ZYT9zTsqSEwMRfu5Zr+TZb0mJaSGX0jvurTdoPb16FsY6MIiJp/7YkW0r5iS/sL8ZIGUUIRa0HG3jy2M2GMHpz+8YbXYEEBgCBMP6iv0Y/ifq+4Gu6WIl+J0A2IYbx7ikolXPqVO7sPr6stwecUWVywPNIyU24jtLL5eZdaBAMB+HO4slRSEgS6tFzjw8/WXUa4t8ykQVBnMAEVwA9XFArFwNh13FgAP2IkMGC7z91o9zlNfKXNtYuUuoO3P5G1JIEEnHlKK62MbfHeNy4O4Slh7BudNB52ew==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY4PR01MB17494.jpnprd01.prod.outlook.com (2603:1096:405:356::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 03:51:35 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0731.010; Sat, 19 Dec 2026
 03:51:35 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH] vhost: properly report invalid HVA in dirty page logging
Message-ID:
 <OS3PR01MB1025153851E7434DB574695A6E75B2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <kshk@linux.ibm.com>, <mst@redhat.com>
Cc: <fan.jiaming@hotmail.com>, <jasowangio@gmail.com>, 
	<eperezma@redhat.com>, <davem@davemloft.net>, 
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, 
	<netdev@vger.kernel.org>, <michael.christie@oracle.com>, 
	<mjrosato@linux.ibm.com>
In-Reply-To: <42686e91-9b9d-4605-b59d-125490578e98@linux.ibm.com>
References: <20261216213207.455768-1-kshk@linux.ibm.com>
	<OS3PR01MB10251785149A4554B5E416186E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<d5d18c61-c07b-4bf1-8e27-91fa9703c406@linux.ibm.com>
	<OS3PR01MB10251378CA8584C9ABB87BCD2E75C2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<42686e91-9b9d-4605-b59d-125490578e98@linux.ibm.com>
Date: Sat, 19 Dec 2026 03:51:31 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0007.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:9::12) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <8f0e7bf1-f573-456b-b0b5-7cc7b22932e3@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY4PR01MB17494:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a7af305-692e-4df2-c582-08df5d836031
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|25010399006|19110799012|8060799015|22091999003|24121999003|25031999004|12121999013|23021999003|5072599009|41001999006|55001999006|24021099003|6090799003|15080799012|1602099012|40105399003|10035399007|3412199025|4302099013|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?U2VLdDA0QnQyOHRYZ0hzZnJEdkJxUGhrNU1Sc2E2R2JIR2xwc0ozUS9QV0Q4?=
 =?utf-8?B?aHV3UXdQVkViZlBwS0NkcjVwbE9PTDh0NkprUUpnaDNpSk5ZcGxpM2NaNEs3?=
 =?utf-8?B?TFIzWDdOTDFVZTY5Y2dCdWpYbXhvbldSVXNKQUdVL1NJTGRrL1F3enRUd21j?=
 =?utf-8?B?NmVBVzFLVFQ3enQvcG1GdnovT1J5elZZSTM4QjdEZ2gxWDRYTmVubEtlTFNU?=
 =?utf-8?B?RitFemY5NGkxeEF3STA4RDVHR1BIZ3dNdk9Ib1dsNk54WFpWUEJmWkJqVmhj?=
 =?utf-8?B?dUNLRWtGTkl6ZWY0c21PRjV6VkE5dk0zVFZuU0lLSzdUZzZ0WVExNWtOWkVu?=
 =?utf-8?B?dEFQRDZ1Ukk3dDZRRHBIM1llTGxYOFZRS2dZZkVmUE1uMGR4TUI4dFpmSC83?=
 =?utf-8?B?R0hxTFVzSzdMdHFVY2JJVTA0akFQb1J0Rm9laFEvNVJzaEdET2wwVUwyYjBs?=
 =?utf-8?B?Zkxud2V4TDU4T256Tmc0Y2orem5CMFRNSnpTSHp1WHh3eTlxalFROXhYTUJu?=
 =?utf-8?B?Y3U2OFZyMU45TzRHUlRRL1Q0RHRjRGdSbXlla25LbkdrU0NHY3kwZkc4L3dH?=
 =?utf-8?B?S2VzV1hhUnB3WkhHVWlGSlNoWDNmL3BRK3o0U09IU2piVWtYdGVCQncwSVJs?=
 =?utf-8?B?eUxyS1gzRm0wbHViMEprY3FQc1pCeEhSUjZzVUFKbWhPR0VNQnpLZ2N0dDRM?=
 =?utf-8?B?UmVxTlg1amVjMTFyMTdGZXZvRzB1QktyTWFWUjBvTEE3czdFaURBYy9JTEFW?=
 =?utf-8?B?Z0plSUdVU0hxTEw0MzduRi96MDZuWDY2UTdOaG9HUkhzRDY0MTUvaERUY3BG?=
 =?utf-8?B?bHVJdE5IRmNCNkxTblJsaDB1c29IbFZETENJTmdiazI1MWRJMVFUditCdnlE?=
 =?utf-8?B?ZXdJUUwrTEYyOUlpZ3lWZDJ2RHRlT0hxemZ1dlBRNlhxMnVTWm10Qjlpb3p6?=
 =?utf-8?B?NHZROXluVVBVQTdLeXhuRkdnQTVHdURoZ1ZWaTFsOTN5b0xOVEpMRzR5SG9l?=
 =?utf-8?B?TlJnekZGZXFITmxBV3NsUTdTNTBMWGlpd1pXVVFXWm13TVFJRld5Y201ellZ?=
 =?utf-8?B?b2VyQnZUb1NzSVY0cUxiSGZtTnNvQlRHT2UwNFdXbENIY1J4bFN6MG9YTWJv?=
 =?utf-8?B?RTZ0NWh2dTZBRmsvemFjbURESEUrZzdreTVURE1VY3NIV29qRzB4S1dGOFNo?=
 =?utf-8?B?aU5HTllGSVdzSHU3UTlBb1hFVndjcmdFTzNnS253dFF4b2xPMjl0UDVuQTh5?=
 =?utf-8?B?SXVuQURPQnoxaFd2VEltcVJXOVhrVnlhQUp5MVo3MmdMM0gyUHBmL0p3QzYz?=
 =?utf-8?B?ZUlFQnp4RUJaeS9KaCt0QWd0Z1lMU0RGUVVjNlVCSW41cDFVeU5BUGhQTmds?=
 =?utf-8?B?Yjk3bGVMaUROMGlOeStnNTJMVWNWUU4xc0hNZ1loMWFIYzcyQzF4RGl0eXZt?=
 =?utf-8?B?OCtaRG5aT3V2aEtTZ0VSWEVVZTVWTDlROXRnUlFIRkcya2lBZjJhci8xY3l0?=
 =?utf-8?B?MEc4V0xva2pSbmZ1eE5VYThOZGk1M05JNmI5Q3Jhalg0MW5qNS9iOVBqNWls?=
 =?utf-8?B?ZGRwcVU0NmFRSFBuVXJjY2oydWZnUUNrSkt3dE8zczNhMlhjZHJHem9lcWVo?=
 =?utf-8?Q?xgzNUh2AZN3CPOKBOYuD53v9bLGjRoaKgvUEcItcfdhw=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S2RuMThKMkQwancyeVNJRDJJa1M0VE5sQVg0M1pucVduRXp6b1lRdnlNem83?=
 =?utf-8?B?K0dWOW1PQmZqWVZsaFljdDJWcTR3d1RzVExTOTRLOEJLN2xhVzZzd1FoQkRk?=
 =?utf-8?B?SmZZeU9IVWNiZXV4VHJqNHZUUmdJUTdkVmFkUzRJN2xjd3NrVDVtQWdkMkpw?=
 =?utf-8?B?RnJ0Q0VWaVlIRWU1OUNycFdzMUNhNk9ZQ0JqRm1EbEIzU1pBT2VMaklwUVJi?=
 =?utf-8?B?VFFjRUxndExsLzF6TzBDa0ZHVFRPNGpnbWxWa1NIclNKMkxObjI0anlmOGlU?=
 =?utf-8?B?QWdvWExGYi9DSzNkRUREQlJ1M2FKcGpCUUlyWEpkTEpGSnFmYnV6dnlnc0ZM?=
 =?utf-8?B?dElVeUh2SjExbXYyN044R09ndTUrbkRLdG0weEhIL3M5ZnN1MGFZYU52V01k?=
 =?utf-8?B?VjBHNmRTNUM5RkFSVXRPRWQyd2I2dVRoa211aEFMMlVVaEdaUXVLQ0psNnRN?=
 =?utf-8?B?b2pVd0h5emkvRHQyT0tzM1BocGZVUWFReEZKODdwV044UDlFNGFyRkZ2NzA3?=
 =?utf-8?B?MTVoRTJmbStEY3pTaXpNQ1I4ZUxJQjVPLy9NYzVOeFhSTVNHVVNjNHVWY0ds?=
 =?utf-8?B?TlVVTk8vckpmQzJRK2ZRVU5SdkxwVm1pT0h1Zm9qWGZXUnFVbm0yWTdSaHBw?=
 =?utf-8?B?TmUzOWNEMUJ5MTQ1NHM4bTFKWnJQajlHaHdkeHJ0dTZVbS9aN0c0djhqV0Fs?=
 =?utf-8?B?azAzSTg2aGlHb3JsNUdKM1AwNVdrWHNjbXhZRFdxU2Y3dEU5cW9ydnZqR1F2?=
 =?utf-8?B?TllYcVRqcGdmeUZUNTY3enlOaXhRUE9TZXZwcDNFL3hNOGxJV0JubjRqZlJC?=
 =?utf-8?B?MW8vMlRWZ0J0cm5aM3RRQm1xZFpYcnNMYWRVMUs2R0pXMHBVNFV2a1FtTlI2?=
 =?utf-8?B?Q1k3M01pTkROcm95Q1YyNlQyOGVPWDJqSUIyYnA2MXBFSkZTT2tqUzlRMk5t?=
 =?utf-8?B?WVdWanVWQmpUc2ZQcXhQdnJDYks2elBnUmFVMU5weDZHZ2tCWithWWVpc2lW?=
 =?utf-8?B?MlhKaWt2U2VEbGpVMGk2SjN2bTBtSElUMzBiTjJDQmtNRFZXc1FQQkxLWE41?=
 =?utf-8?B?YWhvdVFROWZrUFZOcG1KQ3FDTFpuWG9aMTdXendRbStpM3owK2JSVVFpUWRl?=
 =?utf-8?B?Tk9FSkJsc05GN0J3ZG1SejhQMXQ5bVJqMWFEeGZCZGZndnZrSDBrWFMyUnJr?=
 =?utf-8?B?UzJFdE43c25KMWhPR2IwNFVhQW9aVDVqM2gzY0dhWmM2aS9XcGhSQjBmbDhJ?=
 =?utf-8?B?M2hHSU0zS1p3UUMreXNPWEFtYXUvSU5XMng5eTBNTW1sQi9TTDNDd3dSeDFP?=
 =?utf-8?B?bEF5L3ZNMU12SjdxV1VVN2wrTzFYUVhxbTJEL01RejAxNmlNU3E4ZTNvdUFX?=
 =?utf-8?B?N0FOTXlZZWp3YnphTFV5WVN4YzMzbEJkVnFjOThtR0JRUTJBMGk5MmxYc2Mr?=
 =?utf-8?B?Sy92c251czNJYk9sQW9iQ29VL000TitIbDlVcGhqSlhCMEZSVURLYWJuUUVS?=
 =?utf-8?B?NjNSQ3lEL3p3RjN0MWkycWRQcmRETE5wRU1tU3hlaE83WGRtbEE1OW5BcHZs?=
 =?utf-8?B?ckZFTUJyVTV2cCtMdXhiMlRCWGg0Z3RxTHYrNFZMZ3hUdHE3M3k3dmU1TDhk?=
 =?utf-8?B?L0tkUWFySE8xd0Nka3c5bVlCdExTc0p4VlNZS2NrZ2hFZHFaUE9TV0dHTUdN?=
 =?utf-8?B?UU93eEczTUhEb1kvMDJWUEVoQzFEWWsrMEs3YXhvNzNrdzNtTVJXR2UrRjR4?=
 =?utf-8?B?RkhDcm1tWlRrSU1NNzdPOTZSdnRlaTBDdkR1eEkzTitYNWNJRlh6dWIvNzlY?=
 =?utf-8?B?NTltcVlWVGtwUWkzUDE4WWlPWW1ibW1wOVRYMGxkaDFCZXFtMVZjczVSNCta?=
 =?utf-8?B?MUFjaFBEemlqR2Z0MmpzMEpjTUlKY2p6YjMvRXk4Y3dOanc9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a7af305-692e-4df2-c582-08df5d836031
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 03:51:34.7953
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB17494

> On 261218 04:02, Jiaming Fan wrote:
> >> On 261217 06:18, Jiaming Fan wrote:
> >>> I don't understand what this fix does.
> >>>
> >>> is it simply fixing a return value that no one is receiving?
> >>>
> >>> maybe this cannot be a bugfix and carry `Fixes` ?
> >>>
> >> I agree, this patch is no good. After spending more time with
> >> log_write_hva() I have more questions than answers.
> >>
> >> The function is passed a HVA range as hva and len and its job is to ca=
ll
> >> log_write() for corresponding GPA ranges.
> >>
> >> The outer loop, at the end of each iteration, increments hva and
> >> decrements len by the same amount.
> >> Then it does the next iteration on the resulting, now smaller, HVA ran=
ge
> >> - a "tail" of the previous range.
> >> This continues until len drops to 0.
> >>
> >> Inside each iteration, an inner loop walks a list of HVA ranges
> >> umem->list and, for each, intersects it with the above (hva, len) rang=
e,
> >> then translates the intersection to a GPA range and calls log_write() =
on
> >> it. This part I understand.
> >>
> >> But I don't understand the purpose of the outer loop - why do we need =
to
> >> iterate on an ever-shrinking HVA range?
> > There ?
> >
> > MST requested that, and v4 added the loop:
> >
> > https://lore.kernel.org/all/20190114125357-mutt-send-email-mst@kernel.o=
rg/
> > https://lore.kernel.org/all/20190116085442.3836-1-jasowang@redhat.com/
> >> Wouldn't the very first iteration already call log_write() for every
> >> existing intersection and completely finish the work already?
> >>
> >> Another question - what, if anything, needs to be done if intersection=
s
> >> with umem->list don't completely cover the HVA range passed to the
> >> function? Right now it returns -EFAULT only when absolutely no
> >> intersections exist, otherwise it just silently processes whatever
> >> intersections exist.
> >>
> >>
>
> OK, according to your links, the initial implementation (v2) of
> log_write_hva() didn't have the outer loop.
>
> Michael S. Tsirkin commented on it:
>    "But there's one point left here: if len crosses a region boundary,
>    but doesn't all fall within a region, we don't consistently report
> -EFAULT.
>
>    So I suspect we need to start by finding a region that contains hva.
>    If there are many of these - move right to the end of the
>    leftmost one and then repeat until we run out of len
>    or fail to find a region and exit with -EFAULT."
>
> (It sounds like he wants -EFAULT whenever the HVA range passed to
> log_write_hva() has any area not covered by ranges in umem->list.)
>
> In response, v3 added the outer loop, with a "check and log the case of
> range overlap" comment. But, it looks like this new v3 (still the
> current implementation) is identical to v2 in when it returns -EFAULT.
> -EFAULT is still only returned when there is no coverage at all, and v3
> still forgives partial coverage.
>
> It looks like trying to combine log_write()'s with coverage checking in
> the same pass results in complicated code.
>
> Maybe it would be easier to do all log_write()'s as a first step
> (exactly as v2 does), and then follow with coverage checking as a
> separate step?
What do you think, MST?

Do we still need the outer loop :) ?
> But introducing an exhaustive check now might break something...
> A minimal cleanup could be to just return it to v2 - it'd be simpler and
> produce the same effects faster.
>
>
