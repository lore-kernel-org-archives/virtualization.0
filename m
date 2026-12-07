Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651957;
	b=TnW07/15y38UuYQsH2PJHVzHhL9bU1aMA48Lj2WiyaffYEucp9Z/om6C5VTtKB84QnuI
	 dI62BrFmI0zxjXXpdD1P/k4awCRGbcKerUl0gLC9PmUWzC2U0+PE94K7mT3fkL23z7ksd
	 jqsspU+bme1H1fRCO/npvtNJJSu+eFqsebPfhIDvcW84cGnsTF4vGPQmc0m+sp3/+hIxZ
	 7Ufc95+Bej1/5W5AP7jhtE3QpwcY2Y+l+pGprihLiG3CyXKFmYC3Rbon8OoM2oS2fGgmk
	 T/lomTnF8Twm6zg3webW+0GlxLwBtebuughxccn2J6djwCSv87S30ywwGMihSpoFNcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651957;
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
	bh=ZPSSIJ0LeYM0ohB3b//tnE8tDZfJcvC612acyt++K7E=;
	b=Btemk0wi2PE5jkOpbmKjgpnB7RVWwYhpyqFBmfrIwaCk7XYbF9ZuXBMycJ6CuaJd/HXG
	 eh3rSkVdfkIZYHrs4+efdSOy5bxJezIJwOxXcCruGSyAa8GV+VF+eYTORGxPKGfDz5RlN
	 fQhSFod9oVpBBdNruTQZhWuh/5veQQvr1cMgRRZYSZrzC4L9tpPZNk2bNB2BHiiNEXqk8
	 etreTdEpopPGITCeaWBF3FincvTn87v1QX5aaukD5TG2HH2DKmmaLm9yl8egOH0Cwy1H7
	 x4vMRmGrVlmZl2fS95U1TFaKyypj2djj5ehm99IZOefbpG0nuthEBjwo895kiQDZdOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=Jms5cLax;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.3
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010003.outbound.protection.outlook.com [52.103.43.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916AA606A335
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 13:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 916AA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=Jms5cLax
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J3tal9FfKTML+xOY6tv8m4BMTnx/SYGhoUngRvzKjjYk29jifYl+E2hpkVDb/OgdYewCnwgqQMU73Qy/X21fJXtAfO4NdP5oTZIsHJvOXsT19euJDt92Hopm0cFyn2nh1twoX8iVMHQFmG5rbzRHWI/r7SBtIFXf6bf1J9b5bHzCut76Ed+U+tOrGz/SI6PStd24vsTBLxJR00aKp774t67aXtjtKk9u/xz+f5WInH9rTGtFIQwV9dwM7BeBDPzGLMPM3E5vOcEUkkJS+DoxUdS5tbMosmtPvEpFoG+x2uKVWNWyC/A09uIinE2dk997ByPJ5x0QawFYprd0SEthnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZPSSIJ0LeYM0ohB3b//tnE8tDZfJcvC612acyt++K7E=;
 b=nFp45ebnh3OtfYRalXzBujkfFTBt2W6ntG7rKf6SFaDn76U644FnB9dAkFaI2mizhxSugVqVno8azFN04spaziX1trzNQiaIvEms+yOLGvw3zgRifN2+QsXrTPSrIie3f1C9Lhx3CmqCnMm83jW2v7gqX//AD0mAqeGxznx6HZAGrYsh61ckQKA/5yy0pXSsRKK1B4mPGYJgpvujU87a/gLwPwCKHftLPWfwUixzMyLB8nVgfeB9qgi3KT/Mk8ekxVMiArP+4TKKK/fCyxF0JZmadf8fc51qby5ySSLgBSUpoh9FPAYfjF56wt1GXoaZdvWL3y1p3OcfJU2YHxFiHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZPSSIJ0LeYM0ohB3b//tnE8tDZfJcvC612acyt++K7E=;
 b=Jms5cLax8qFIQYjR75ckYn/xfZ9o82YA3yz5mTtEGe1Au+6we/19TzUGJlP34u1MC+CYoAePFhXWAfkkfNtVv1EyXDgBPW380/TO5l9HReL7XHUwuDexV5lDfaSWIQDrfpAUGiWwyhrh96zB1X8NmNfSIMK2Pp8hpjAwUCAWF6PwQ9C78xG45mh7YYcEchzGumFnZhucx5nS1NhKCX8Os3CFGbk60qB4cSrC/wgN3Wbenc9ehws7aL6/GiDai26lxOd89IzMwMPyvZtvnwJmq/9G7g6++yxEyKQktqF0BifXrKDjdvW0RupyZQde5WDgSHXEnoOwQw2E2TN5xLs0XA==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY7PR01MB17938.jpnprd01.prod.outlook.com (2603:1096:405:39e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:59:12 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:59:12 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_net_2/2]_vhost=5Fnet:_drop_TX_packets_w?=
	=?us-ascii?Q?ith_a_bad_header_in_the_XDP_batch_path?=
Message-ID:
 <OS3PR01MB10251EA8AFAE703FF475BD621E7572@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowangio@gmail.com>, <netdev@vger.kernel.org>, 
	<virtualization@lists.linux.dev>
In-Reply-To: <20261206132636.17250-3-yanhaishuang@cmss.chinamobile.com>
References: <20261206132636.17250-3-yanhaishuang@cmss.chinamobile.com>
Date: Mon, 7 Dec 2026 13:59:06 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TPYP295CA0059.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:8::20) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <81e97eb0-6f82-4c95-878f-425d48cc0d57@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY7PR01MB17938:EE_
X-MS-Office365-Filtering-Correlation-Id: e22b740e-53bf-4576-fd0e-08df546a4560
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|15080799012|25031999004|22091999003|24121999003|24021099003|55001999006|19110799012|8060799015|25010399006|51005399006|6090799003|5072599009|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?Ykc0d1FnK0ZzN0E0cC9rZGpySXk4U1NudGRoV0FlYW9Xa2J5aitiVm1reVBw?=
 =?utf-8?B?WEF3M0dQWit4K3Y4YVhrT3RzcmlyVS9ERmJyKzIwVG11TGtwbjd2d2xlMjJI?=
 =?utf-8?B?M0ZUb3NxalNwUzM3YWtzSzN6WGIrcmFUU3RueUtRWGkvS1pWOCtzdGJFRTQ4?=
 =?utf-8?B?MFk3S0tMa3I3K1dBbGlLK3JJTTB3SVFaQUVyRHp1Y2plSTIrcVdRM1R3RElX?=
 =?utf-8?B?NWoyNkoxUnFBYmhaUTZZS0h4V2R4UUQxRlcvUHVzOVpoUkp0N3JPd0RUZWYz?=
 =?utf-8?B?L29LYXdQcjRjWVJxdURBSTFvaWR4WE81c3hXeVJVaGJPMWlqSTFtaWFuLzk0?=
 =?utf-8?B?QlZackdLZTQ3aDNsUEQzeWJ4TGNucFV5c2F3WTl6WkQ0Snpod1ZQaXNoN29J?=
 =?utf-8?B?Q2N5Z25wVTBtZXNXdHM4Q0syelVTWHh0L21pTnhRcUs3dVM0MXhGazZoVnRu?=
 =?utf-8?B?TjQ4YWF4Y2ZXMG1ubmEwdnNOVHJSRjVFdm1EdmZLWXM0cVM4NWJUN3RZbm5x?=
 =?utf-8?B?VFMwM2ltL2dueVJYQ0c4bkVZcnNwSjh1NHZ2aW9sQm4xNnl2eCs4Q3J0UW1t?=
 =?utf-8?B?bGpNc3UrM0FGSHFBRjB3M0lPa2N3bHVQZ1pjRGl1YlI3WEVBMlNlT2ZOVlgw?=
 =?utf-8?B?SUwyd0w2eEpGODArM25aSUx6U3hNQjdqYXlrUG5VYy9VTkc2aDFNV1Q5cDZk?=
 =?utf-8?B?ODYrbFhEQkg5aER3Yk44MXNMeGNRNVdQTXpvZFBvMjVFaFVSL0dvVmx1WUEr?=
 =?utf-8?B?VmJodzlzNzNuc1BEQ1dQaCtyb3hkUmNKNVVYOWo0M3pXazVwUFJZSjB4czJl?=
 =?utf-8?B?a3F3dXdnWC9tTndBM05ZbTBXYmNTY1d0VENSMEk2Wi81bTJQSk1PNGUyVTNk?=
 =?utf-8?B?NERsSHlnSiszaTUydmNKYmNVa2w0amprekxuRGJub2pBVlgxOElXY3RiRFNj?=
 =?utf-8?B?c05jS3FFdmNVTG5HUWJFRUpJQXBTbHRFMmNyaFFjd051QzZHdTFoVmRHNC9z?=
 =?utf-8?B?TDk5RUN2b1hRWFlhcFNSblZLT21OL3NkODdaTU95VW5MTmdwVzlmZEQycldF?=
 =?utf-8?B?a0hteDgzVFhUNVhJTVVldXRLU3loREg5anVQdjlhNGpwbm5ENVY4OWlVZW5t?=
 =?utf-8?B?N0YyN29rOGh2ai84aTlzMEhFN0tuMFJFZ2grUzh5bUpQMW0ydnc0K0JiTmZK?=
 =?utf-8?B?Rk96ek0xNVJkZ3ROSWxEYi9IbkEwYWdmOCt0TWVtTXFNRHUrTHh4Y1NRamk3?=
 =?utf-8?B?RVNUNWRSdXh3cE04WGlmaU00MENCdmJGVkVOV1hTU09sd0JHVW54VVhpTGgr?=
 =?utf-8?B?NzZWdUZ0N3psbUo3UFBjUVNYVlZobDdyTFZ6cDQrY0hodlpCL2phWDFNQXJr?=
 =?utf-8?B?YXRtMXhtc3o4QVQxbU52TXNhbnh6TmIwSUJBWkpSNGUzcG1jM0VRTlN0NHZ5?=
 =?utf-8?B?SDZKOElmeVllOXVsY2xKcjlsSVR3RnVObFVNcG5HNFpsNjNMK2RyNEdoMzBN?=
 =?utf-8?Q?PbC+Oc=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SDlZY3A0d0g1Tk0raEdhK3VWOU9SYkZtZDhJRkhhVTZrNDlGL0lSK0NDbTV5?=
 =?utf-8?B?SkVBdzY4b3ZPcDRhQngxK1JBS1dvNG9jMDZOUjdMdkJxU0NoNU5EMmxhYWor?=
 =?utf-8?B?Y3RubVRJL2U5ajNBREdRRlpRaUUydFN4RldtaHJYNW5TNk8wSlVtVTZGdTQv?=
 =?utf-8?B?Z0F1R2hEVnkvdDEvVjVIYWI0c3d0LzFHOEhWeEo0cGZGWUxyZDFTVEFEZTd6?=
 =?utf-8?B?aENOWTFVdEtueHlLbGJ3L3ZicEJ0VURYR29pSmlOMU9nTm41QlV2YlRSVDRM?=
 =?utf-8?B?WjgvOEJtcXIxZHQxK21jbjYxVXA2ZEt5UmFTdHdQWXNRS3VpMlhhZHF1cytk?=
 =?utf-8?B?dzVZNnBJVGxJTUNrNVQ4ZWtpM0ZpUGNjSUIwcWQzaXc5QWFpME9ISm5RbVJC?=
 =?utf-8?B?MnpwdzFza0VENmltanI4by9uMlRKWC9veG4yQ3E3UGxmcUNlNCthR1ZRNzF0?=
 =?utf-8?B?U1lyU05XTnNXM2YwMkdHeHJadTBHTU1pWS9MSUFSaWVpNXNNTi9CcHlMZnFH?=
 =?utf-8?B?WjNSZ2VPcElILzAxUGkzbzZyQVRGeUpFZWd2RkNuempVb2hKOFQ2bFlML1E5?=
 =?utf-8?B?YXV0WUEwSk0vbjYzaURnU04wN3JXbGNSbW9JbFpiSGxEY2svdEZhcTRCWGNx?=
 =?utf-8?B?eHBIZTJtWHRYRE0rYno0clhDNHVrc3JqVzJHaFpxaExTYzdjMFp6bWZMT1VW?=
 =?utf-8?B?cmRxTFYwUGc3SXhDdklYM3NvWG1tNlZvLytENEx5ajRkRzZWMU9OWjQ1OXd3?=
 =?utf-8?B?THJadkpVcTEzSHJZRWVPVFJOdzd6bElFeHc0VzRlcnJGQ0NYS0MxWmJBYWhr?=
 =?utf-8?B?ci9pV3JabmhZQTJNcXVpMEszdnB3cmJLVlB5Sld0ck1qRXVySFVBZE9yY25h?=
 =?utf-8?B?MWcrMS9ZN3ljeEFTY3FONnZtWlFESXI3WlhCaWlSSzBHWW5qYVZ1bWFDd09F?=
 =?utf-8?B?emVxOHFCUndXWkJ5bWRyWmRabTJWV0ZNNkZKYWxXMnQ3RXJNakZLaWZqekVl?=
 =?utf-8?B?TjNQTzFIU1FLdGdvN3ErajNwaDMyZ0xjR0huQzlubVlWVVBZY1FUVlBKVGRV?=
 =?utf-8?B?dlpjL0hsUGpGZHBheC9vY3pDOHhWd3RmQ0xMUE0zd3VINUp3ak5iWG5QQksy?=
 =?utf-8?B?akNEWG1ndi9ISTU2Tm82QnhVV2lXcGltazdDRURrR2dUQjA0QWh1Zm9YS1VN?=
 =?utf-8?B?ZnRBbnZzSzZieHN6aHNKWStjOVBDNk5TWlBnUlhZOE56anIzQkZPcFhSUWFM?=
 =?utf-8?B?NUExelVnWTcyemhrL2E0eDFTWnFjSjJ3UXE0UVl6enB0YnVrTTdobU53dU9H?=
 =?utf-8?B?OTloVkh0VzdVMGk2bnFuL2pVTnlCMTc2Uk0wc1pTYjAwTy9hVjROdXl2SENQ?=
 =?utf-8?B?NFpRVUdJQjBDTFphT3c1ZURCN3hJYmtuMnkzZTh3L0FhVWVnMUhrUTN0NzFD?=
 =?utf-8?B?Z0k3NlJkWnIxZjZ1R1RUSEdEODZLazBqTHNhbUU0a3QrRzNtNDRHVDdKUlF5?=
 =?utf-8?B?L21BVEVZWTV0dG1JM2x6WVVFVnRud09mT2hzUVNVc3NlSWQ5MTZSMnUvQW1z?=
 =?utf-8?B?Y3Y0d0lMODk2RlVUcDBJVVpTYldWbWFxZ2pWRUN3VCt1TEI1ck5xb0NVaVMr?=
 =?utf-8?B?RURVOTFjeDVnbW0zWlM0QnlFWnYzS0RzejliYUViWnhKT1FkTGY4QWkyTGIw?=
 =?utf-8?B?YmtFNFg4UUhVeXNGSTgzby9uYkZlY25wVkZHT0NhS2JTQ21ESGJ1Nk5OSGFi?=
 =?utf-8?B?UDNnbEFtQ0VXV2JaUUZZc1ZkYmJDTTByVWpPSlUwbHVLQjdiTkxaZVdGd1JG?=
 =?utf-8?B?ODZpRjVla3NVNTVwZzh6blJuY3VDZXMzMVV0QktvNTBLaDZWMkpGTjdiZGkw?=
 =?utf-8?Q?zP+WIyvecNlNR?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: e22b740e-53bf-4576-fd0e-08df546a4560
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:59:11.9699
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB17938

> +				pr_debug("Fail to build XDP buff: err %d", err);

Missing \n?

Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>

