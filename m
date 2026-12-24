Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798095960;
	b=SNA5eZclR13NioSkwkGUqQmW/TlI0yUaWaGBi0yUe+Bleb3ggBXDuso2IrbxQ6xF5VM0
	 8vFXnqxi4tMXcLPuGxx7nKpjY4jPEa9TLM11dCReG5edkHG/0dQW1quQqhMyv23mHqJeY
	 09xiBd+698VIv8/kstYqaALLdAAl60vTLWvkqVE/TabsWr00S9ONiDK23XSFavLtMbgA3
	 zpNlUHLP/DVfqprHVq8OKxZtQC9Da+ZjZVNIls+Te6RvLogyh/i4wrrdCL6ZsGz7rgXSX
	 OGYDehSKmijI+YXmZjTDb86DYEjUy0WWpZ89pCy83H0WzU3stKHyYn679GtglZBuWbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095960;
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
	bh=/wqzfmvG7B7APw+w27iiqFeMiMp6GCb/OdSbQFh9xaI=;
	b=lSXIaCTaYi7KxjebScwp9V3Aa59nWGS3zSwgm6abghh4smkuyCyvh4t7n/57eIyKbUPE
	 mMVo9YsJQgKQamAdUe7PHOV4i+WDuTgaQ3usmUEvy+J0NMiiS50UqZ1obdrbPQbCekAhW
	 zzA2nVoVgVZrinB2VyXQEdjL+O2bqgoX4RF6egOP1UaQcZSEmaEn4Oe2yiw6KGTmjwgqN
	 vJ+cntlxB4bNujDZoUZ+qxb5Iv/3v5K7QI/mx+lOk5t7HxUqsxIqTALKYi6rSkyWWWqLw
	 Inc5167bs3RWrtPe3RTAa/JSOYcQ8A5S2rSb3ldIuZ5XbYMiXFVwUGLj5Vi70eLkgxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ApIAw9pw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.19
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010019.outbound.protection.outlook.com [52.103.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E41606A31F
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 07:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ApIAw9pw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v4VQqJ87UMRd8Iq7BMhO+fAUjwI8qgm/f/Ei5eOKMTxz/7blynmGy+ndwPMPahjqf5Ql3Va2fUgzuGvKoeowur9tIVdxcAovwxr6QaGxE79mW+Ou1X+geDUWbYchZ8xLEo5CpYLYQvqZ5jtv1+6c/4VGZIOXE8BHKcZomr/7N8iQtvRFaCopWpxFGD9vRVFcWMc97ei9iRDVHRzx8f/5EzrpteKCLjkFUwSzwdEaGi8vBljF/xhkxbMnkHgIt6ZV8uE01JGkYuBT1KySCYtwXtTP+okCOoEfqd6RmeXpAfamGKIQrsY7YaHCZpGvVHxg9+WfYtnd+HjwV16hUWFEWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/wqzfmvG7B7APw+w27iiqFeMiMp6GCb/OdSbQFh9xaI=;
 b=WjYGawaBaqALykW71NzIw+XtNyp81U8NW+wZSqsdYaw9YZ+eXzsADDzREPLu0M6/1fwM8I0THFl1F3pvNAyfnQy/4GdQ6pRud4nlKIK7DkfNe0CXpHBKO9jzjXEquNkx/3Em7zV9aOHdbMg6hJHgjwIOtqaMKgHuasgC88km+SQ9Nae6JDPbDWPxO65Lob7545rkGLakY16+1wjHkac7cs4SQ9KyYejF+WSQnOj3/tIZrmxcoUXtMbLkmcM9BUWTvDfrHa1ytQe8IYhTKW7lqqNOdVRlj67mpUSoDUdtNC6OUHUPkVVmSK0JKfy2/9RGQ+OysqOn6BuWcgpUblSWdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/wqzfmvG7B7APw+w27iiqFeMiMp6GCb/OdSbQFh9xaI=;
 b=ApIAw9pwuecQ8apEwb3iZxioiJBvw4uritnlcS4wHoLlZF+iCYUXFyRbhSDlk7qWn5PR33XQzI/gz7XqwagWaMCTxYJAMGXaO6b79SfxJwCtcYkVVvK5Ge4e1CwlW55TO0ZLwugRv9Hz+OKw7JOx3DZiY3lmoQD/Z3lOunqMo/CmTEBosuoBZ0F02twJRliK3LyBfGwWxSZaMBxcOXd1R70UNCDWTbCf4EVrlaLfrDF1a6SqV2QEvwIR0J5Xjtt2E4ZpbPNm/2mD6DooB1L06NMsgnukDJF+B9ZUI7NEaEt4fD33Di0zL8Ky0AGr9WYCArGjPeO4SCpCqxCpIXw4Ng==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OSCPR01MB14804.jpnprd01.prod.outlook.com (2603:1096:604:3af::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 07:05:54 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 07:05:54 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_net]_net:_virtio:_fix_out-of-bounds_rea?=
	=?us-ascii?Q?d_in_virtio=5Fnet=5Fhdr=5Ftnl=5Fto=5Fskb()?=
Message-ID:
 <OS3PR01MB1025154CE6F384FC861BF6C30E726A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <xmei5@asu.edu>
Cc: <mst@redhat.com>, <jasowangio@gmail.com>, 
	<eperezma@redhat.com>, <xuanzhuo@linux.alibaba.com>, 
	<netdev@vger.kernel.org>, <virtualization@lists.linux.dev>, 
	<linux-kernel@vger.kernel.org>, <co%2Bf9eeccae9ffdde11@bugs.sh>, 
	<stable@vger.kernel.org>
In-Reply-To: <20261223190548.3010183-1-xmei5@asu.edu>
References: <20261223190548.3010183-1-xmei5@asu.edu>
Date: Thu, 24 Dec 2026 07:05:49 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SE2P216CA0184.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c5::11) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <df6778f5-75dd-4489-a3f3-cf2340103005@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OSCPR01MB14804:EE_
X-MS-Office365-Filtering-Correlation-Id: 9752743a-8564-4e18-9f64-08df618c5963
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|22091999003|25031999004|24121999003|24021099003|23021999003|15080799012|6090799003|25010399006|41001999006|4140399003|55001999006|19110799012|8060799015|5072599009|51005399006|261223233016899003|40105399003|1602099012|3412199025|4302099013|440099028|10035399007;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?VzhJVXZOYkdzMXYwb1FFdzl6b2FpaEVGTnMrU0V3V2s2cDZESGJWMytIdzVw?=
 =?utf-8?B?bUt3S3BUVG1hMFhkMTlzN2RiRVlPL0E2dlRCcU5NSGRsRkJkcVBUT2RpYlJK?=
 =?utf-8?B?ZGJIMURBQmZnVFd5engyTTFJY2d6ZzZIcG4rcFZMUElDd3FVWXlOL2RMNEI3?=
 =?utf-8?B?TVR5aFhhdjl3UmdXbWNMRXl5T3V5RWd6MktxdFVUcHBHcTJIUC85NWE3SXkv?=
 =?utf-8?B?WDI4NEErZFEvRDdFazE0NzJ4MnRLcE9jZkpTZ2NYelltUVdLZmlxMWUwQyt4?=
 =?utf-8?B?dFljL0dvR051dVZ4TjVJMzNYcHIzeWhrWThteFFVV3ZRc0ZqMDBSdnNyMUsw?=
 =?utf-8?B?VENqMlJJUytIN1hKeWh3NGpKSVlOZldsQ0l0UEdIdnpxcXFiUWZVYXExY0du?=
 =?utf-8?B?VFpjaTJxMFBTUGE4aSs5MUNDZ2pMeFg3NDh5UUpmemdQQ3BrWHZPKzl3aHhI?=
 =?utf-8?B?UzBFdGdCdjBqalFYSkFuNDJyOGxjM3J0cFBqMDVpb1VEWUY4VnJCNHNjTDJQ?=
 =?utf-8?B?ZUZxWVpNeVlnUUU5aVJNS2ZXNWJ4aG9jS1hsSEZiWlFDdmRKY3RzMi9rcXVL?=
 =?utf-8?B?SXNOS0FWTmNpcmlocEg0eE5yMElHSVJxZ2M2UkhGWVdRWGxaekl0SU1zN1pB?=
 =?utf-8?B?V0t5V0ZwaVV0Q0kxam1FTXhBRkF2dENybzJOZnlyVlh6c0F3c0tZK3hUelRL?=
 =?utf-8?B?OUhydmZHQmhlaHdpanUvVllMd2hMaS9HOVhSdVQrbndac1lqVDFzMUI1alR5?=
 =?utf-8?B?dnBaU1JDUHZkSUpIbjAzR2tEQ0RqblA5WnVWdWVWblNOdXpDcGdRbmFkbWhw?=
 =?utf-8?B?QllRZEZpN0tESjFNYlFaR0JaWFlvZXlTYjRtMFA0a2xDZEh1VktXZ0RqdUpT?=
 =?utf-8?B?ZnRtOFA0VXhxeHowNEtIb1RXNG82Z1cwNmdxMEJhU1BUcWlnSitVTFhHb0w0?=
 =?utf-8?B?ZGtPNGVXTlpFbUNtazF4ZWVMQklyYlZLbWlIeENOUElUTTdRVDUrbERrYWFH?=
 =?utf-8?B?Um00eVgzeXA0Z3ZSeUYxMTdTK0ZWdGV1L2NjSVFvaW1TbnVuSlUzSjJKRm1K?=
 =?utf-8?B?OHBhOUsvdXJuV0pZMkdZR0Z5Tm44eW9NczNXYWIrSXRTS3J2YVVaS2wrbEVO?=
 =?utf-8?B?V3BmNGtwcCttNjZVS2NNRVV4QWd0WWNidHBBbG82VHBweTNaZER6TXcrTzVr?=
 =?utf-8?B?R3c1dFYzb3dyeEV6U1RRQlRranN4WkpKM040RDU1RVJvcklGd1kwLzBvTzhH?=
 =?utf-8?B?c1ZyN2Niek9xd24wckk0b2JlUys5bUV0VTczVWIrTmhTWEJCck9hYk1XeVZO?=
 =?utf-8?B?TTdXNVkrbkZMOE42TG1HdlFaVE1tWXFEV2ExS3l3SnhQVjNGa3dmMFhKclBs?=
 =?utf-8?B?Q0ZMSzRWaHVTNlpFRWhXdWg3L0NSV3lFeitWaHZZdStMeDZoV1hBQjRNNmVQ?=
 =?utf-8?B?MENtWDdrNzlzbzNQQVlyaXVCcUNSZUdhbEVCd0ZZeVZHeEgxMENSWEtLM1My?=
 =?utf-8?B?aWJVU1NHTldvY0taZldhVkMxOEhyRzR5bEMvZERtRzlaSFptTUVCemdFN1Zr?=
 =?utf-8?Q?QUp3TWDEOdgG3i1X0AyKVsHaU=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ano4Z3lJUUV4ZU9BSjlPMFBjYVRza3NXd2dZMWowcjE1WWFlYmVrMkl6R25y?=
 =?utf-8?B?eHMrK3BsUjRsUUZqdUJlZDl0OFhBYmwwTUdPY3RPY0NJaks5cnhBZ2kwQnlP?=
 =?utf-8?B?TStXMVVwSTBhN3BkQTRTb1VzYVNHVGlSVTJwS0ZFYzNnL0dTVXIwQ0pHQzA5?=
 =?utf-8?B?U1d1L2IrVE9MTytyNFJSVXg1Nm5QeEdhckhTNk5leHZXYnFpZFAzTjQ4bmQ1?=
 =?utf-8?B?ZVlVN3pOMEc4enNOUlV4SnFsSjdVK2s3RGZibU15dHllV2U0aExOT1pTZUsr?=
 =?utf-8?B?VWRDZ25wY0diSHp1aG4wdXJJSVQ1aTE4eXcyS3U0azRDN05mRFRsRXZOdlZH?=
 =?utf-8?B?ME5icWxzQW96aG1WTUJhQyt1UTFsY1Z4YkVXbmtjMU9FeHNTWmRFVjN0MjZ3?=
 =?utf-8?B?UUtSUDhTNUJFa3owcDZ2alU4SUFnUFhQWURkOE5TSCtjRElRdUxnRFlhdzFU?=
 =?utf-8?B?VTBDb2ZaK3hJWUM2THUrSlR5Mi96TytnTUczeGd5RWNxRU5QeHZ5VmNwUEdo?=
 =?utf-8?B?cERFMXdmSE5YWnVQUG5TV1ZGWnhMYU9DeVArQi93SHhDcUwvUU5TaUhNOXpy?=
 =?utf-8?B?TWxKcmVldjRoTGJnalRRMUVMVzRrN25FYjFDOWRaVzkvNitRbWRJTmUxOUNP?=
 =?utf-8?B?b0I1a05ySXpEV1VSenhieDBFWTlWQjdWRjQxeHNVLzJ1ZjlDOFROMURrQWRp?=
 =?utf-8?B?UlVFcjFiNElDWWthelRIaTgxNGJUZklYODRrSWk2SnNDcFlSUVF6ckQ4aUZq?=
 =?utf-8?B?ZlEwanE5U3p6b3ZGSUlGbjlBSHJHNStkUzczeVVMaFhZVXRydU1hWU5FNUdv?=
 =?utf-8?B?V0tDMnpTNU45ekc4dmlBYys3LzFMZm80TTdhRDdUZHQxSTJpK0JiRm1ZZmZ6?=
 =?utf-8?B?Qmp6aEN6aXQ1K3l3Nm44MnpCYVExR0s5ckdNSTVyZEQ0aWFFK2FnU3c5c1RG?=
 =?utf-8?B?d3M3Njl0bk1UN3YzWkV0dExQdFg5RVFPQ1BhdytINGQzSWczQUZ6QmpIUTF2?=
 =?utf-8?B?a2RKRXRyRk9UTmwyd3RmdktIUVorTzBnN2FJVnBHU3VINDlBcUNaSjYwUEwx?=
 =?utf-8?B?VG9XNC9uSld5STJMR2ovN3RPSU9KRGFRU05vT1kxaVlVZUU4OXVldm5relNB?=
 =?utf-8?B?aVhIR2M2YlV2SFhsdjVOMmExa3IxQTZlL25iTEhhL2ZRZlhPb3RIWkhpNEpm?=
 =?utf-8?B?cno0Q3BwbUVwamNGSVRBVUdaMFA3eUdPb1VSTFJ3N2NCcEpJdDBmQmZqVTRi?=
 =?utf-8?B?RGhReFpVQURjcTdyNXU5NUhoaFR6UW9SUkcxakNVNFZGMEJ2MG1pcS8yZ2JY?=
 =?utf-8?B?QTV2UWNPQjlsQkhOdHNJMmdSZ1JYVEJEc0RKMVFsWk15MWtUV1dkNUZZa1cw?=
 =?utf-8?B?UDUxYUFGNWlMOFNBM0lBdzFaNU1FeVhKV1BwcEJCSXV4RHdIZVorQU8vektt?=
 =?utf-8?B?RGJoczlzb2xaQ3VTQUhFa1N5YlhOOS9UTlNpRmtlTi9sTUdZOC9xdy9qMFRI?=
 =?utf-8?B?YWhQWWtpUmJPdnY3VHgzWlU4UldXRElWVlA4aVExdzV2QktmUFJXbWxuR1Uv?=
 =?utf-8?B?MTF2UGtnWktSY1lSaTc3cFlzSDNIMHBjK0x1RzhhTUhWOFpqYlpVb3gyRmNB?=
 =?utf-8?B?YW1IUHQyS09RdlZQODVOTE1jdkpGMk5rd1NDQWJyaHRuUVdIakdWOS81cDJl?=
 =?utf-8?B?R0tacW9relNuTzZWZkc1ZzgyK1NhOGVLNVduSCsxOURDNXFJQkRWclFrMUNW?=
 =?utf-8?B?UThrRDRGS0lHcmxVblRWRlNVOE1QaUdkbmFCNlA0ZzNKTkJtdDYvU01XNWgv?=
 =?utf-8?B?Mm9HanRRWjUxc1FLejRSWjBVRmZjYS9QSDFyVTZqNVRBYU83enpEN3UwNlh2?=
 =?utf-8?B?R1dFYmRZVjZqL1o0bkQ5cVRDcEsyeWY3aXhYdFR0WndRNjM0VUlKaUc1L3Bk?=
 =?utf-8?Q?Nabad0lMJbpDL7hVvf1f6GiB6sCfSBrG?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 9752743a-8564-4e18-9f64-08df618c5963
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 07:05:53.8955
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB14804

dup MST's patch:

https://lore.kernel.org/all/dfcede18b8d54519bf586b8e5099e89ec63bf014%2E1792=
668082%2Egit%2Emst%40redhat%2Ecom/

> inner_nh is never bounded against the frame directly.  It is bounded
> through inner_th, which it must not exceed, and inner_th is csum_start,
> which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks against
> skb_headlen().
>
> That chain breaks because the two ends read csum_start in different byte
> orders: here with the caller's @little_endian, but the parsing below is
> called with a hard-coded little_endian =3D true.  On a big-endian tun
> device the two differ, nothing constrains inner_nh, and
>
> 	iphdr =3D (struct iphdr *)(skb->data + inner_nh);
>
> reads up to ~64K past skb->data.
>
> The tunnel offsets beside csum_start in the same header are __le16, and
> the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
> virtio device cannot negotiate them in the first place.  Little endian is
> the only consistent reading here.
>
>   BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/li=
nux/virtio_net.h:518)
>   Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
>   CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
>   Call Trace:
>    dump_stack_lvl (lib/dump_stack.c:94)
>    print_report (mm/kasan/report.c:378)
>    kasan_report (mm/kasan/report.c:595)
>    virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
>    tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
>    tun_chr_write_iter (drivers/net/tun.c:2143)
>    vfs_write (fs/read_write.c:667)
>    ksys_write (fs/read_write.c:719)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
>   The buggy address is located 7872 bytes to the right of
>    allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)
>
> Cc: stable@vger.kernel.org
> Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tun=
neling.")
> Reported-by: co+f9eeccae9ffdde11@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>
> ---
>  include/linux/virtio_net.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index fc9667176f23..3135dae031a4 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h
> @@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
>  	inner_l3min =3D virtio_l3min(inner_isv6);
>  	outer_l3min =3D ETH_HLEN + virtio_l3min(outer_isv6);
>=20
> -	inner_th =3D __virtio16_to_cpu(little_endian, hdr->csum_start);
> +	inner_th =3D __virtio16_to_cpu(true, hdr->csum_start);
>  	inner_nh =3D le16_to_cpu(vhdr->inner_nh_offset);
>  	outer_th =3D le16_to_cpu(vhdr->outer_th_offset);
>  	if (outer_th < outer_l3min ||
> --
> 2.43.0
>
>
