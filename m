Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797833514;
	b=k6jAJqy7KOoyCFApoOWCdthwDLOSKFyoiILYYu6/8IxDDJaqSAEOT2Ti3NPHdl+Tdigy
	 hbaRBfrHIEZCKTBM4lVERAAfDF8FTmRBrs+QiYmE5V+v2q5h1HKlF1RO/DZbsZYek/Nyf
	 cBSitlLscBFoXdO9vFpcJ8nIdlotNoAXAK3QviesSyam3UTGejtX4rWfrZOpytEc5HqfS
	 KxEOuMefYCj/h4cxlPyr8fYJTN4dXeXGCLG4REG1qFBJql7D2HVSCl82xGMjpM24GSLOA
	 c8d83Wlt9uJC6dz6rN/v3BbmsqAVVl43RJTq7s3JPb/F9pDcHa0up5Csjlx3+zJT6bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833514;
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
	bh=p36QMWcgTL9o9LrWhhWe17R0nridc4WIuKkLNYELtgc=;
	b=VDFhcs0yhCn+xSjIlTHDUwXQIftM5fU8M0r2xhm8zLmxxYZpMwIjUW12bSxNLRtxYexn
	 Ul1KRMdRZ1z1he0T8/Ay3kNlu6K/9oUzPVV4njL7a+uElxVkbg7U2QnN1itzXD2wDv8mA
	 8un75toeQ2rZ+VB41tA/P2fzZ+8BnWO5pVvWSh7ln2hdU058l9rSaUcn8SYhf55worJqP
	 3aJucYnAvXwD8D236GmDR458WskKLy1ax01GWG6QXbdIuQ81AwMBI03dpBWMQrXdxVMNh
	 iMsURv3HBqJ1HBf9Eu+imspCBAAJ2oXzQWS9ncoJNZ7NKnNgj3XQ/j5L1oJHONMEjcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ZvKz+Nkz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.29
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011029.outbound.protection.outlook.com [52.103.43.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CB7606A338
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 06:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5CB7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ZvKz+Nkz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lkhYJ43LV1lwW4T69HJQZKnkDhTPW7dYYrrUA4n2/g23mJ+wyBlFU3hiYTSBEtj2M4fyRq/OkG8He6kV1exxi6wWtTdv4RumBUg+5PMPbEnAlneerM+quKHgkJ+ziqjXyXiLmO5suc8CdIAyCdemxWEa0leCtvQKZdIQG9yJ5N2Vy0aDE9Hr1rHXLIORXQ9WlP0EUj/Jcgas0IorinChIstEP3YMf4Yj1GqVM/RGxHj7pePWVZRPUlDMt7AGyVWFvSrPIR63c8/QV9nI8z5u9ZDsqwaMl1ZSbdB0IZD8LG6h7eeETvRT5yx8Ha+fK2OsqsNnFLQ3QG+aFi2xwOiNNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p36QMWcgTL9o9LrWhhWe17R0nridc4WIuKkLNYELtgc=;
 b=ATsY250KWZzSzhNi/FY3uVSC9cm9K9UlPRyhGuC5vjqc0AMuA/f8FwCGsYO+wrnWFFZyY28gKXl3Uv8yGqTn7m0pBd21blmDkV3dOTYB5t+F5VVavIpj7YA2hLCititLPY4JuULwE5NIAnv65AOlnSPf3drI6C5PQHqwzm7GJ8TS4mIKchedGOSOidB07hwTO5QoHcNOOCHsJDJPskFbRkyDdb+mVytx5fFE9HVWuJLO1jLH7aktMjV61eNPnGIjqvsyQEoAb3Als7OYS5kIDFRwhzE1OQYClX/2iBcDRWGWCZQGUJ1mtk+WjcjbGCYquuEtVTPTPHvlRtdfdhfKOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p36QMWcgTL9o9LrWhhWe17R0nridc4WIuKkLNYELtgc=;
 b=ZvKz+NkzgIpqLhbyJodi2CA6IujW97P6YpXTcoCcxMV1oqntqlCt7zFv09/xbaenLFE6HEorypV7n6RQXrGIgGyzm/t4v/mf+TBPTXA8pcKUgS5HwteWTfU79phiPL4+Hw6xbVbm129GV2BKYlFLmKLHg1uqeg0jRkbCZn7ecsTTN5rKXUauo2pbBMi0iz/UCfKfrf7joouNfWMgHqsBsNEkvmSvlONIjrg+xIyQ9OmKcCRlKbSKs+AQeaQje7tLl9AlkEf5UTJt/kUysiF93C6y7hW7apxDVZ9n1yfmuSCYV5H7+lBZ5TUHidwjsb2fWmePezKC2aGW7AJ1u+vclg==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OSZPR01MB8171.jpnprd01.prod.outlook.com (2603:1096:604:1a6::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 06:11:46 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 06:11:46 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH] vhost/net: drop the second grace period from vhost_net_release()
Message-ID:
 <OS3PR01MB1025147507253B221DFADC180E7592@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <qiliang.yuan@linux.dev>
Cc: <mst@redhat.com>, <jasowangio@gmail.com>, 
	<eperezma@redhat.com>, <shunsheng1218@gmail.com>, 
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, 
	<netdev@vger.kernel.org>
In-Reply-To: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>
References: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>
Date: Mon, 21 Dec 2026 06:11:41 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0042.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::20) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <e14c72e7-87e8-4152-9560-ae7ab6986fce@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OSZPR01MB8171:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b803b4f-ea0f-4678-e1e1-08df5f294a7d
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|24021099003|6090799003|5072599009|15080799012|55001999006|25031999004|24121999003|22091999003|25010399006|19110799012|8060799015|8022599003|440099028|3412199025|3071699003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?UVBVdnRCZXgzdXJtK2ltVnFOYUxtdnFrM005RzJoU25vWE5ydUdPeG5aVmdU?=
 =?utf-8?B?TVF6VW5zdWYzZkg0UjZxVkNoWUI0WU1HYW5uL0lnSnJ6U3JIVlFtczBLcVBj?=
 =?utf-8?B?Tkd2Y3k1cWw3UUVORzBlMkZpbHh5OFRYbGhscTc0OWhEQlhXMTFjR04rUXBE?=
 =?utf-8?B?c1d0VW9BVDJLZzJnQUZDSkFnb0tLTEppN1RDdTljb1BrbEdmeFh1aEZjdXZi?=
 =?utf-8?B?WkJvL2o1ZGJnWXZNd2dOdXZRcmxyMmRPeWVQK0RjaEZlcUlpc0ErSW9hb0Ex?=
 =?utf-8?B?dDJ2V1prQmNOR3lkL3VpZE9iZ1g2QTA4dEp2Q3k3L0p3MU1GUlRobzRseEVa?=
 =?utf-8?B?RHh3TlJVTkNiRzFhK2pPb3czQXBzVjl2dHYvd3JJR3lXOThkRGJqSDBLc1ds?=
 =?utf-8?B?S0RCMGRYaWQzTDJBOUlmM2NvS0lXcDY4S0FBSTA3R2xJWktIY05jQzNRcU9x?=
 =?utf-8?B?elVCdkFQVk8xK0Q3U1Z0WVRQWkNwUzZaYTRTZGlVWkJZM2R2QjB0d0dXeVdS?=
 =?utf-8?B?YzVENzA2TkxsRlB5M1JTZW5PNzdOQTlPUGM0RlFMSTU4Z2RaeHVZajNEVkgv?=
 =?utf-8?B?L0J6TFNvZEM0NjBBcTBVdU00NjFmMkNkMFFvVVF0elJGeVZWSmZFMWRhSkky?=
 =?utf-8?B?SytKWE5jUlZkc1Q2U25Md2RYa1RQb1RDcFF2YmNrUWhiNVM3TWVqZGpRMFc0?=
 =?utf-8?B?c1NNM1ZaYnJ4eWNkV2c4N0tocnFPUWtKclVwVy9BTDVTdGdJWk11YkZaTFk2?=
 =?utf-8?B?OGEwd2xaN3cyR0JQS2FBS1RYODNhNUQvRm1oa2dzeDJINDZDcVFYbTZMdnRt?=
 =?utf-8?B?K2xsWWh2YXdFNXFaR0tJdm9wcmlhTVpmbitmUkxicSt5RmdwN1FLS0laejFF?=
 =?utf-8?B?NzN0MStRb25UWHV5REZuem4xNG8rS3lyNlhrYUpPeVZ6Ly9xQWZIZktxMS8r?=
 =?utf-8?B?UTdiSkZHNTBNS0N3ZmE2K01uZmgvUm00NE91d1RTUW9OajA0aEMzYzlaYWFC?=
 =?utf-8?B?UThRL0FlQnQ3Nko0aSsyUGhxZVhPczRrWndlQmlxaEczZnE2Rm10VEVSaTJU?=
 =?utf-8?B?SStMWkNkdTlGU0gzenVKZngycXppRTViWE9waHJ3M0kzY1kyMUQ3LzQvVi80?=
 =?utf-8?B?Nk94T1Z5Z3pMTThpcTlhNzcwbTJhaVRmOVVIdEkzZnJNQW8wYVN1aGtPZFBo?=
 =?utf-8?B?UTlUQW5ZV213QW9IY29NWE5qU0QzSVlYNkVNTTd2WGJuSUhYSGNSTzM4UGcr?=
 =?utf-8?B?ZXpQY0tySnpWY3ZjRm5FcEFnQjJadXprQUpEdGJPSnlYSEs1WE5wM1IxeCsw?=
 =?utf-8?B?Unc0ekxtU1pMNjh6VWNMNlpybW1waUUvM3E1M3lKNWxDanNvbWlVR1psY3Nm?=
 =?utf-8?B?YXVkL2JyMVhXTENBcjVyTmdDQTVYZWd1eHNzRUROZm9sWWlqU25pK204UXFl?=
 =?utf-8?B?Q2V1UW5mR01YYXFSUDlOMTJzSkVBWmtlZzhrbnlRPT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RWxpS0xMdXdza1FmZmdtU0I3TkgwVGpxa1FLQyt0N2FucW05a05hUFR1S2NF?=
 =?utf-8?B?Qy81SGg2ZVJPMDRSdzEva2lUUVpTenRNZ0w1RWd2ZGJKMWhZYytGalY4bnA2?=
 =?utf-8?B?RWIyN3QyTXpCeG93SGZXZFBSektDVGwxWFRtZUUrTE8vMWxSSEg2OGVLWG43?=
 =?utf-8?B?NHhZeTJrNXBpTkRwakY1cnJPSC9XWTNRTkxBZms2V2syV2poNnVtbXVITXZy?=
 =?utf-8?B?aXV2S1pMakdtajJEVGhnaW5PVkdiT01IbEx1cEdGYlRQUDhtTHZjZlJtdlpN?=
 =?utf-8?B?T1JKY0JETEZhWjBPdFBFbmM4MERiZm8rZE51UG1wWkQ4T3RrNW45SXJ1L0Rm?=
 =?utf-8?B?Yy9jS3V3VnBucG92MGlmTS95TFVyS29JK2tTNmtGaFJsMzNzWVdoUi8wN0RP?=
 =?utf-8?B?bDZHYXBiNFNRL2F6U2Y1Wk9FVW8zbDU1VUlxU2huSmg3Ni83bnhDa1J4QjFV?=
 =?utf-8?B?TzM2d1RoZmh0aXRpQlRJSTVaOVN0bW5zTUhkd1ZvbmpCQ2U0YWRHNjBwbnRF?=
 =?utf-8?B?Q0xLNXZzM1pPTHBITWdhdk0vVnhGRjZNaFNCTHlVMjhOVHNNZCtyRkFxbVk0?=
 =?utf-8?B?VnpjRXU1QWtrMUdIZTJUNUJteHdMZ291TmZlckRXYnNSMGI2TkkrSzN1Z0VK?=
 =?utf-8?B?RGZDMHgzbFBQOERNbVNYdjJNa1I4TE42clU4bWN6Z2dmZ250N0ZsWjFkT0wv?=
 =?utf-8?B?THY4UWlkV0w3SjdlVWEwMTJzT2JiNEtMb0VDOFhpa3o1cURoRVU2RUtxQ0k2?=
 =?utf-8?B?MnMvWjlsMThBRTRBUmxPM1hOYVRuREdRZkhkWEd3aStsMmVNQ3JFKzBGZVE4?=
 =?utf-8?B?RjZCZzd2MlJBQnJ5eDFKWWVKa2ltRDRpOWxZdUYvUi9tN3hWS2wyWTYrd2dB?=
 =?utf-8?B?di9OT0dIWXRhdVJ0MWV5c3ZFd0tNK25BVFY1V08xSUZwOTR6M1pOcWFIK0E4?=
 =?utf-8?B?ZnpBZVZOdlhTbW1GU290TndvaStWY2o4amdVdnpVUGFBd3FhNmh2Rk14RVRE?=
 =?utf-8?B?YkcvTXpwZzhsOEk5dHo4LzdsRG5KMzN4ZExlVU9iNVEwemdLTVMzKzNBc1N1?=
 =?utf-8?B?cXRhOUY2ZERjMm9qYmVUU0dCeGxFZVdoUzNKdkVxdklCVWVMeHg3ZnI4MWVm?=
 =?utf-8?B?VU1WWGNUUVI0WHZVTzJkZlNOeGpkNDRPVnNNcTBKejFBSkVqMmFwdGJkM3ZQ?=
 =?utf-8?B?bkhGTzdSQWZGNFBFTkZQajk1amtXN01ueUIreFBGczRsYkJ3OEdnQWlqeHZZ?=
 =?utf-8?B?YnRFT1pKRjRUbitIendSWDJVbDRibVdFU01iaVRlbmtnL00zTzhFOEJseWF2?=
 =?utf-8?B?dVBuOWF6blQySGhxbEpwbE9YdnJQUW0ydmJNL09zQWhUSmlxeE54UkZZd3Fl?=
 =?utf-8?B?c1dWSUtLZSt6aHBMSzZzUU1yRGkwYVJXK0dDK3lYQnllRXJnNngrNGxPbEUw?=
 =?utf-8?B?Mkt0U3UrbE4zazhYa1Bodk11U2lJZzJqNDdEMDJ2MzgzQU1jWDFWQ05UTWp5?=
 =?utf-8?B?M0tuRWdMeE5JTFJQL2hpeDdaWkRrbXlPWWpXSVgvbDJHOWVkWEdwQ1RlR2pz?=
 =?utf-8?B?L1hHWXp2bzVaeFBNclFuZ012TnYxeFRSRWxjYzBiMFdKZzlpRXNNNHdHajVF?=
 =?utf-8?B?bkRnSjVJeUhiSHl2WXl5Ly9lZHA4ZEE1VlRScnkza1hYTWlSWXJjU1BJL0F3?=
 =?utf-8?B?dzJ3cFFabW5lOEw1V3pRT3F1SmhUdG5OWllvSGt3V3BPRDdtY0FzOVRKU3Fa?=
 =?utf-8?B?d2hWVkxRM2FxMUFtd2FML0xrR1BOaENOK0Y5aG1jM1huUlVtdkxNWk1yK1lp?=
 =?utf-8?B?dkhnNXk4a3g2Z2hhUEhvV0VRUjhaeFlkaGJCY09ybVNvOHgvd3JuL1hzM3ZM?=
 =?utf-8?B?c1V1bXExQ3lYT1NKckhHVmlTb1FTTnV0eEZGQ3R4WW5GZ1E9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b803b4f-ea0f-4678-e1e1-08df5f294a7d
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:11:46.7095
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSZPR01MB8171

> vhost_net_release() waits for an RCU grace period after putting the
> sockets, so that vhost_zerocopy_complete() is done touching the
> virtqueue before it is freed. Since vhost_dev_cleanup() is called
> with sync set, it waits for a grace period of its own before freeing
> the workers, and that one already comes after vhost_net_flush() saw
> every zerocopy callback drop its ubufs reference.
>
> Closing a vhost-net fd thus waits for two grace periods back to back.
> An off-CPU profile of VM lifecycle syscalls on a 32-vCPU guest showed
> close() of /dev/vhost-net sleeping about 5 ms in vhost_dev_cleanup()
> and another 8 ms in vhost_net_release(). A VMM closes one such fd per
> queue pair, so tearing down a multiqueue NIC pays this per queue.
>
> Drop the synchronize_rcu() in vhost_net_release(). A callback that
> can still be inside its RCU read-side section has already dropped
> its ubufs reference, so it started before the grace period in
> vhost_dev_cleanup() and has left the section when that returns. No
> new callback can start, as the backends are already detached.
>
> Closing owned vhost-net fds, with or without a tap backend, takes
> (median of three rounds of twenty runs each, range of the round
> medians in parentheses):
>
>   fds  backend  before (ms)            after (ms)           change
>     1  none      11.82 (11.75-11.83)     7.81 (7.78-7.83)    -33.9%
>     1  tap       11.63 (11.63-11.69)     7.70 (7.68-8.60)    -33.8%
>     8  tap      100.73 (99.75-100.79)   56.65 (56.51-57.91)  -43.8%
>
> Fixes: 803b45f83129 ("vhost: synchronize worker freeing on vhost-net tear=
down")
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
Great patch !

This makes vhost-net depend on the grace period itself, not just on safe wo=
rker destruction.

A small suggestion=EF=BC=9Acan we document that guarantee in vhost_dev_clea=
nup()? To prevent someone from accidentally damaging it in the future
> ---
>  drivers/vhost/net.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 4b325e771645e..d14b944905186 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -1452,14 +1452,17 @@ static int vhost_net_release(struct inode *inode,=
 struct file *f)
>  	vhost_net_stop(n, &tx_sock, &rx_sock);
>  	vhost_net_flush(n);
>  	vhost_dev_stop(&n->dev);
> +	/*
> +	 * Rely on the grace period in here to also cover the zerocopy
> +	 * callbacks that dropped the last ubufs references in
> +	 * vhost_net_flush().
> +	 */
>  	vhost_dev_cleanup(&n->dev, true);
>  	vhost_net_vq_reset(n);
>  	if (tx_sock)
>  		sockfd_put(tx_sock);
>  	if (rx_sock)
>  		sockfd_put(rx_sock);
> -	/* Make sure no callbacks are outstanding */
> -	synchronize_rcu();
>  	/* We do an extra flush before freeing memory,
>  	 * since jobs can re-queue themselves. */
>  	vhost_net_flush(n);
>
> ---
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> change-id: 20261220-feat-vhost-net-release-gp-1518f1b3efc4
>
> Best regards,
> --
> Qiliang Yuan <qiliang.yuan@linux.dev>
>
>
