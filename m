Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797465444;
	b=bJVNHI+/KhNIvTgDGpOt24kfyWrNAL54Abx2A9oNrdHfoRciXy/NhNeabQyB57ZI+dux
	 trm72xXOa0dhjEx4mCz4EvnSeB94OsHfXIfisCa3X6NHgvi5t4LSGcRfaxnT9YlR648bB
	 gwscBThtMdNGLpypaV9bUOR/S1tarDO/fTjkwC55qU9U8JxD3gVrANoy1vDj3hZ4/6KyC
	 hxgw3zNap9keWrNHOD76LBh8Z65SRaOpJllio5WkZ+RaLZRHz5UY4OfUgPpyc8p8eIBEy
	 /uyE6JxI+iC40RF6CV6rBuTJ88HuSjc2HhizSRxAN6Gk7lXrN2/ORZwXxs0PtI069TA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID;
	bh=7E4h194Rff5Njbe0IeXpAYWl4nMrkS1R4OvclY9894E=;
	b=1JLDS+BCvf3ICnuJfzTO5DIwxvyxrt/4p09dHD0pU5uqkwvMu2nk8rvjfaJ3qIJSaj0y
	 izrdTInlklhxGZsYQrX7nb3k+DTRvbnNhuAtfhVoh754SgZhM5nXGpd+H0C5Wz++KXMwz
	 cI2Po1YzvNqO5PDGYorVFv53se+NzgO+HFKhyuRt68DIuUDe2/kzj03VuX43Zpog5DptC
	 VAJYDY/p4lxAnWUhFOJlHFc1UfX34cMEw53fKVUjBPk0Mw44hyKD5DuUpjJgEwFPB6q3J
	 QW0ok00yJw/kC5uoZOK0acdCyopHtFw9bRQ1023EzVs9w+fnDbxUSOur6uttr6FRmXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="lyHeR/cf";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=xP1zpdG6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F60606A320
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 23:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F60606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=lyHeR/cf;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=xP1zpdG6
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNK4SZ2236454;
	Wed, 16 Dec 2026 23:57:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=7E4h194Rff5Njbe0IeXpAYWl4nMrkS1R4OvclY9894E=; b=
	lyHeR/cflCriYi1PpgKbhdlVo7pXuGXv+uAfDT12sCCFCscwp+H0/aHDha5gxF27
	z7+6InSDW3Wb/Bd3bhB33ZKvju+ArH756yZWGkPBKlUYGgGU/BV45LZGgK1dBdgm
	4rBYizz3jvbOCteAt+mA1+bhuPGrMlYbw91j+4Ki+Orm016b5lBPxtM6C0rMGmyx
	UUY97q3Se9e+GiwEqjTs4yMpo04aBqQQJN7WvNzKpvBYyE0AC/9g8OukBIqGM1z9
	ll6rScofFzZHRFBm68XnKgb6F/Ca6YIqz9HWavjXxHUbGROW2GMr76TRiOQtWU3d
	v5q4bdC0H3D4MPQRc/3B4A==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyhbq936-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 23:57:10 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNsg4J2127393;
	Wed, 16 Dec 2026 23:57:09 GMT
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012004.outbound.protection.outlook.com [52.101.48.4])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jm2fmkrwr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Wed, 16 Dec 2026 23:57:09 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VTc0EFodmvLfKJFCm9FRb98ErW+vIMEkGU+a4PwkVWTc3CRoohIuY86DXY8vv0ZEjRzsZLEpslilrDlrdqgod52Lv/+oIzyEMjsDBfK9623T2/Dv5pcFyW1o2kid+jrUj0yh3n8dw42WcKxyMaXtsX7iTwdOhMH0saGsoaryVmex30yuy7/PL0196ss+HtCyPzjCEv3UB1rLQoS8m+GkErqaWKbkRwYgZN+roN4zImJZIIbj0FU+7gQ4KgrdxkykLo3BdNhXDuJult6OcY7x/F0qAYT+GT1xg0QIJGDzvyP7kq6HH5sZp2HEoHEQVvwtiayuq9YV9lygFQ8lRr4MfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7E4h194Rff5Njbe0IeXpAYWl4nMrkS1R4OvclY9894E=;
 b=kou30RGEg+Sz2EJFbM8ZIxIhbguc2CTdjFW8og4t0DLttrxZhg9Hwn4Ygnv6i/HgN/VcAOmje2jJAYfZChPNTfN2tSeeCgv+bkvFJwoE5kI7mB+ygNNs4JiLHsTeMoJw0Xrw+Df7v6znuG5mCAR8GPySQd/pVJKN+uiO+XiBNESEdc6CnPqcva8irtjEqL3cepmEgZkQkdZtywuXlg0SX5DAz1BnkqANKPiGZKz2FSv5Hl2CXg2a9775S2k+atkXbsCKG9sFakFHhHdanSyRZXieRJQMR0JM269S8ltPesXpPn2rhE6VfyE7AalWQ3wzZg7QNvmNJNB+yaHCu3iitw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7E4h194Rff5Njbe0IeXpAYWl4nMrkS1R4OvclY9894E=;
 b=xP1zpdG6BrvgGbcsCwUHSUCIIcVI6LscVfkGYTeOMx9/qWCrTOXa1R+n039rh7TO0LyptevccgXs19J+G5VM4aujGgBor2kze35njIo/zcVW9UDWeX6r7e5sElMTOBYs9FulLrPkeHXUAqk3VZ+CkwyJbCw3XloDjiTT5pyODMM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM3PPF905D77450.namprd10.prod.outlook.com
 (2603:10b6:f:fc00::c37) by LY0PR10MB202953.namprd10.prod.outlook.com
 (2603:10b6:404:22e::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 23:57:07 +0000
Received: from DM3PPF905D77450.namprd10.prod.outlook.com
 ([fe80::11f0:5557:25a3:6645]) by DM3PPF905D77450.namprd10.prod.outlook.com
 ([fe80::11f0:5557:25a3:6645%7]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 23:57:07 +0000
Message-ID: <be762f60-09b6-40be-8718-fa83e7d8e6c9@oracle.com>
Date: Wed, 16 Dec 2026 17:57:05 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] vhost: account the per-device kernel allocations to
 memcg
To: Tao Cui <cui.tao@linux.dev>, "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?=
 <eperezma@redhat.com>,
        Stefan Hajnoczi <stefanha@redhat.com>,
        Stefano Garzarella <sgarzare@redhat.com>,
        Bobby Eshleman <bobbyeshleman@meta.com>,
        virtualization@lists.linux.dev, kvm@vger.kernel.org,
        linux-mm@kvack.org, cuitao@kylinos.cn
References: <20261203120106.2607381-1-cui.tao@linux.dev>
 <20261203124505.2613641-1-cui.tao@linux.dev>
 <d5046f1c-6a04-45dd-b46d-47e21cefd6d3@oracle.com>
 <ad84020b-eb2c-4707-ad3f-264e1fe1d27c@linux.dev>
Content-Language: en-US
From: Mike Christie <michael.christie@oracle.com>
In-Reply-To: <ad84020b-eb2c-4707-ad3f-264e1fe1d27c@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DS7PR06CA0020.namprd06.prod.outlook.com
 (2603:10b6:8:2a::21) To DM3PPF905D77450.namprd10.prod.outlook.com
 (2603:10b6:f:fc00::c37)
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
X-MS-TrafficTypeDiagnostic: DM3PPF905D77450:EE_|LY0PR10MB202953:EE_
X-MS-Office365-Filtering-Correlation-Id: f359827b-acf9-468e-d1b4-08df5bd04a54
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|4143699003|56012099006|261009223027099003|6133799003|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	t3k9v1vjCtBDB/sV5Vvba7fGXX0B/cISwHkPyEQCCGYYYOIy0Ieis66fzxPDg0LHB/NmC9XyIFLodv7j73BFJRPG/tD8vbci4zKhU1YM6w8uWIlEawu1WphmJYN1rd7S2Lv+9dk9GqyflkTAIQ7pXfCQ6JwhYOGwcRL0R386PaFHBh7/PG3gDSM/x/bhBOupWYRyAwWRhqejrSOnkD4yezsguV+h9vkFNXTM7TCJGFHIxhcDYFe9OsxrIaqQvXTJ5kcN129zeTM9Yq2W3BhjagvWwi/n8hOeXqvtGJ86afPb8harqMQ5qkJMFAbB27Eo1bpHhbBn/muk+RSzhDuQM5E1SIaQzLpEuEd0APBbqkNQ5yjssxiIvWWKPCX0W7wyq1lga/5iThRSM1hn5gw4Tdt9crdpGT3JjTS89k0SBw6hiWIjhe3XPGEN/xzphozWwCzeZC0FwCdqOixl+e0DFtpw0D3oezfKd57pZ9ytbimfT7ACK7Dc47gMllcJZpe6/IDjQLCwiNS6dkz9Ti4OEu0o8AvMu1mCstybdbhfM9wHl8QtTrAtx9bY7YKy2apdiNTiBlK0kvhpDZVO0cvLjdP8CLIVWlXMtO61AEiFfIL+V+XQA2eZ5tILf82gOHulC7ym8Xv+cKesFoBPv2YNMeydJs/qBa0zhSipAvZapeQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF905D77450.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(4143699003)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MExodUQ5c0ZGRWRMTVZsNHJqTjh1YkxjZ28xMW1NdURJVU10Qjc1Y3p1Q1ZQ?=
 =?utf-8?B?clE0OGUvWTFTTmcyUDI5cmFxUnJRRmFIVDQ0VkgyN2pDR0s5SVFxZVh3cDYr?=
 =?utf-8?B?MmEyM2pFbUNxeUIzVkJ2blF3cVRaUUhFVnNWY1M4V0JTN3U3ZWdqYm4xTHBG?=
 =?utf-8?B?WVQwd1pkK1ZjSG1sUDY5Q0l6QWhHTFZUcjkxK0FSUlhUem4wRjJJVFk3Tmlh?=
 =?utf-8?B?NVNoUHFHZ2ZWcm9lVFNjSk5Vc0N5cDFYeEVJWGFYLzBEblB4RituT1FvN3Rm?=
 =?utf-8?B?TG9lcDJVVmFncDNhN0dtOUh5NnYyMFNMSjgya3d0YVFQL1NoQW5ka1IzNjZR?=
 =?utf-8?B?QXUrelduZzcrWkFvRE00S2V3ZUZmUHVaVTIvOFVMZ1hYY3p4T0lORldsUDBw?=
 =?utf-8?B?QVEwS0FRZ3lvSHd1ZW9nZkZvelQ3ZVBJU3grZmJ4VE1YOHNzM05NTENIclJa?=
 =?utf-8?B?TkRGaVZPRkZQNUh0d0FSa2psYjNXNzFvNnREQW9sTHByNE9wdmVWTDNreDZS?=
 =?utf-8?B?bDBwUTBtRUZuWXhJV3FkODRhaDBXNFZMNXBkSlJDV25CeG5xTEhBZ08yQTUx?=
 =?utf-8?B?M1pFV1JrRm1BSXZNbCs1YjZuOGRRRVpFcjdNZGNYSUZ0YURFQXY1dDB3QjZW?=
 =?utf-8?B?T0F1RkZ0ZGxOYUJUSzhLVVhxdWN6ZDB6b2c0Z3VjdFVqZjY5ZUpZVUVlOGhu?=
 =?utf-8?B?cXJ0Q2ZjdzdVZitaZWcyNGJXcEJSYmNWNWZEN2c0QzVwUUJESnRBMitZWVFp?=
 =?utf-8?B?YkE1UGtBYXRNdTEyNGRlTjBpd3hJNnRiM0g2TlpHdnV0NHJGUjRkRVJTcFVT?=
 =?utf-8?B?NUJvUnIxSFR1dzJ2QzRIbDJZNVgwYkdid2JKbGczcHhlSTVydFVuMWZpN0Vj?=
 =?utf-8?B?TUFZc2tlMUpveEZHR3lwNFBObEpwU29CblJUUi9QaEFFYk10VHA3am5FMHhG?=
 =?utf-8?B?eXhmOWRQRWI1OE0wQllGeDRSSHp1aEJDSytMb0hhMGx0UVFRVWJacjZOUDI2?=
 =?utf-8?B?ZWwzS0F2NUZJNnNOU2J3K2JJS0g3ODF2M2ZVNTNQM2ZRY3Fobk5lbEpCQlZo?=
 =?utf-8?B?U1RuS3NSZFRGTFhMK3QvZjNEYmdwMXZXUHFMUEVyeGJBWDNXTWNCZU1yZndR?=
 =?utf-8?B?a05yREN3dDlIaVJ0TFNaTmlwTm12Q0UxN1ZMYWdLaFlSUUdVcDVFb2tmL2Vp?=
 =?utf-8?B?WEw3OVZEamNOUEwzT2g0cXFlMnNjMGYwOEZDR2RNc3hsd1I2OFJXaWorQ3RK?=
 =?utf-8?B?b1NTbTlRTm5EcmpaYW5MdnVONjBQUGxDWExjUFhLWG1Na01FaG9Hdmkwcnha?=
 =?utf-8?B?V0NvRVBUeDBPVXVlaTNHSndiaU5hd2pTbEF1MjFYOVlYMDFrNTJQRkJLclRy?=
 =?utf-8?B?SlQwWXpGY0o0MXJOZW9WUlBtT2xpTkRGWmk0TmRDVXF1TzNyeWRXTmhNSk9B?=
 =?utf-8?B?Q3prV293SHFTVU5GVFR6RFpQbHRzTGZDZmFSYkxvRExGdGY5QWp3alg1enJp?=
 =?utf-8?B?ekx1QkUyRjErL09qYmMwRjNmV0kyTGVGb0ZScmlTckhpT0VRa2QydzVNcWsz?=
 =?utf-8?B?SjBxZEtWS0hLNUlCQTYwa1BoVzQrSTdVSEd4bnB6Rkg3ZXZKNHdjcjlHK3ZK?=
 =?utf-8?B?cmluODZvMUZlMENVRThUbkRVT2JJMmUzTEZZNTQ2MzFTNFpFTUVBK1dSY0p6?=
 =?utf-8?B?WGpOK0crcjdFa1JuTVM5TDVYbkJQOExkemY3VzY0ZlZZUjFzOGVWQ3RubCtB?=
 =?utf-8?B?Z3Azam43TUptdmxhRCs4dlhZakVaSUpqMHlOeitKOE8yclhNdlUyMzhWVGdO?=
 =?utf-8?B?VUhmSWg0cUFzTU9aVURZYnpCR3BpS3pLeEhUMUNKOExvWVBKbE5LbWo5Mm5v?=
 =?utf-8?B?VUpMWWFvbkEvMU50QnZFMmoxNXhCNCt6YzBQTUZvbVBycDFSa3dzcTdiaU1u?=
 =?utf-8?B?b2J2aGo1VHF3ZkIwdjdVK0tTdGFVU0tRWmdjcFhja1AyVUZhWElxUmwxN29Y?=
 =?utf-8?B?aXlKTUNQY2ZtcDRZN2V0aDY1U1IvNitYMEJRUHc2REVUUHE4MXFubkphbk1y?=
 =?utf-8?B?a0kyWTVFV2xSRmsyaHNWNllLUG1CWnBtZzNXYXRHSmlDNlVyTUFEc1phK1FC?=
 =?utf-8?B?UkF0bHhFODVCdEh3SU5qTmlpMUljeFduQ0txQnVvK3dYRlJBTXJrSVY1TkU2?=
 =?utf-8?B?Rkt2SVE0b0hBb2UzVGxCeXlrSDdnTHJ3STluNUZmcGVicGZmdkp1VW1GWkEv?=
 =?utf-8?B?M1F4VVd5bTk2bUJHUDQxSWJFcmgvankyckRBU09wRndndEFvOHRyeGd6bkUx?=
 =?utf-8?B?alZycEpweGM5U085aVNTQ0ZOVElVZkRBWlAxNG9uYkRFRUY2Y21XZ3RROGVz?=
 =?utf-8?Q?+97Rs6G13UU60s/4=3D?=
X-Exchange-RoutingPolicyChecked:
	f00zcH/K4vXx67112vmDtDAzW+H8pUrRERKvvpyHGPLLx/UtafHI2pLSWg0hF/7xrTnIIjY36Mgv9JdcKLIbQ2yq5pJlXGPZHTx5/peUJvFOmBfVMKh0vUOuDAFQ3t4vCUiECRI6zAzyYQDU/phZ3KgrhQxftcEVqNl94YiKBuDTrB+BWAawB6k63Rf8LjS8LARsq0t+cFWN5jRcGGx3rRTahD1W9Ke8j1dn0zUD4aSZZ32ZuzAlqcEuy02+QbmoXaHbS1hiNCrPvfSyGj/CXUpzSOw4jPuAepupti8wB8yQGN6dthHyjuM63joBWISc90Ri49GTX7Gxa7O4B5Ucpg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	oBhqT8gqXHhyi8uOQe/U23WhGQbeFDPGNDzLUs+KiWA7G0isqheEAF6Sz+gGWou0Ua87W83WdLCgXQvTsHifkWZ6kQecnOA9+6pkhS96gVPAH6sj64S+22FAuWi1SyKOKAvz+sCGPzFbcFLf6HM3U0Zqhzl3t07d2nEFjiPI/sONkd5v80WOxIlo9Qn4TPPi3ehLFNjVSaZwllc6p8AaxMNoVSCuT3K3f0Y+8h731KBVQLBDMrgG3zi1vfuBMN5leWFw8wjFbxaZWV9mNP6ocvyanhCjaRF1XBOd5QV8ZSqjSLJZQCKG/VpPsP3Ynt8HpYbe7xMjTJuTBz8CiM0BdEtKTYeiX2DpvvxUws1B0HEvvN2M7Zi8h1UDo8dYzMFeYHNRXPHvOgsvyYu8PzRdswonKmILDFOiPvZPyF4dwIwECwcM9dW4fpG1hDIUEuLyOBF2Q23uMc4Hf73GKRT9133aWzJbcrsmQTrcI/GmuPzC1tVKBS7B0PhsIp1CYZOXdBx5rV8753Nz9F7za/IH7FZjWLtI3g7VxAQpftv0y0KTHNK8uRLXqvvzZFFNyUUIHerH36YNupXMdIYUFwvrKhZt6RS4BN14n4QPaBsoBoI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f359827b-acf9-468e-d1b4-08df5bd04a54
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF905D77450.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:57:07.0505
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y6L39sWSy8fk7xvuugf+pjZYYItSEeFnMuE1/gvZRuaBr02BrPTRAsAzfiP715C+LQgYziZkD/ciHYyBz0sIV/Ts6xg0A5ktmFMnRGbw94U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR10MB202953
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0 mlxlogscore=999
 suspectscore=0 adultscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612160095
X-Proofpoint-ORIG-GUID: idsG3ypD0IhTDnQ9P2fTTlTtPL66fChH
X-Authority-Analysis: v=2.4 cv=I7Lw19gg c=1 sm=1 tr=0 ts=6b232556 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=7Gl3-_t3PgB9XO-mQDs3:22 a=yPCof4ZbAAAA:8
 a=7ZFnxk9iAxfMiVXNwB4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12091
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5NSBTYWx0ZWRfX6XBp78JP1o6m
 7Dydj786ePUiQa5/+NZNJI6dOL3AK5VNvQUQHDRDvNUKvufKxDS3VLgiP6qWX+qfXEIh9eGsRNk
 2vfwGlMGthGbZbGO55/hl7ySJoqgD2dcc70izYYbu7K1oPxoKIwi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5NSBTYWx0ZWRfX7kZIZMw88gq7
 KhGxzr4+BRScHbOKPewsiZ5KKidPnrEHsBab3Ppj+k4Wx0zie+69Q5d3ibgVcWw0zhQl43j6+CM
 0BgHsHbJ1itlR+WJTfA8QNMrEjlPqgh3661dfYJqnbpho098g/B3JHzz3xjMHKrLodqMWXUhe66
 rjv+gqSksdAmWDBhybWi2poU9RFL98lsxiU2ToBPcmw93YBrgGYWMUOVbPrylETfk9GDrJWjMgh
 XCKeMpd+ThtDK7NMmE9MFBvurE0XoPMc1EEgv0OZuMt3jI0PKsNr4eFGEEFrFCXNcY2g4CAHfqu
 CFRXnl3umfZ10ghuRdU2+2cA2WT4iy1YXL3uWu3aYcy27wncDWThnH5JUQg8mVSDTGw2J4nwDGj
 2T4ThJgBtvc5WOrzRvye4xcQQ45qkkXKDk7hVytPXm9LHI8ZAsGH/09U/9+q3n43iV8ywgGzS81
 rw6LOeRUO/yWtoJ0deNmYFiqdb6x/glyrjNN+8HM=
X-Proofpoint-GUID: idsG3ypD0IhTDnQ9P2fTTlTtPL66fChH

On 12/8/26 7:09 AM, Tao Cui wrote:
> Hello, Mike,
> 
> 在 2026/12/4 06:11, Mike Christie 写道:
>> On 12/3/26 6:45 AM, Tao Cui wrote:
>>> From: Tao Cui <cuitao@kylinos.cn>
>>>
>>> Everything except the worker struct is allocated with plain GFP:
>>> the per-vq iovec and log arrays at VHOST_SET_OWNER, the memory table
>>> at VHOST_SET_MEM_TABLE whose size follows the user supplied region
>>> count, the pending message nodes, the vhost_net/vhost_vsock device
>>> structs with their fallback to vmalloc, the vhost-scsi device struct
>>> and its vq arrays at open, the per-vq tag bitmap and command pools
>>> sized by max_cmds and inline_sg_cnt, the target array at
>>> VHOST_SCSI_SET_ENDPOINT, the vhost-vdpa device struct and vq array,
>>> the per-asid allocations, the mapping file, and the GET_CONFIG buffer
>>> sized by config.len.  The worker has been accounted since the
>>> vhost_task conversion.
>>>
>>> A container that can open /dev/vhost-net, /dev/vhost-vsock,
>>> /dev/vhost-scsi or /dev/vhost-vdpa, which device plugins hand out
>>> with passthrough, holds roughly 150KB of resident kernel memory per
>>> device after SET_OWNER, and a vhost-scsi device holds a few hundred
>>> KB more once its per-vq command pools are built.  Charge the rest the
>>> same way the worker already is.  Per-command allocations in the
>>> request path, the per-entry IOTLB map nodes, and vhost_iotlb_alloc(),
>>> which drivers/vdpa also calls, stay uncharged.
>>>
>> Why aren't some of the IO path allocations changed? For example for
>> vhost-scsi vhost_scsi_copy_iov_to_sgl()'s alloc_page? If that uses
>> GFP_KERNEL_ACCOUNT will it be charged to the cgroup the vhost task
>> thread is in?
> 
> Yes, I think the vhost task is created by the device owner at SET_OWNER and inherits their cgroup, so an ACCOUNT charge from the worker would land in the opener's memcg.
> 
> The I/O path allocations I left out on purpose: the copy_iov_to_sgl() bounce pages are transient (freed when the command completes) and they only hold a kernel copy of data that is already accounted on the user side, so charging them would roughly double-count a command's footprint while it is in flight. This patch was really about the buffers that stay behind per device.
> 
> Please correct me if I got the reasoning wrong. And if you'd rather see the payload side accounted too, a small follow-up is easy enough.

I fine with the vhost-scsi parts as is. I can add a patch to cover our
IO paths. It will require changes to some other code so don't worry about
it.

Reviewed-by: Mike Christie <michael.christie@oracle.com>
