Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.191.123.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333858;
	b=EuZmFUeRciNiVSlZTiNfifOEt28VgviIj6gkNU1q+fTBYfek1BLNaCUzNs76K61NgquN
	 q7rCn0vNcsyLB+TatHi7/OXgn6NX7HjlA93pvxLWpzMDePbr6LlcJxaPpc4gzlDwygZo2
	 cDWU+1L02MEmq2oJt4D/OfXxLsBw2DkQBR+Yq1/7c2Yw3UI9FnxdiY8RxxwRFIYhj5wAL
	 +jx4omGhYD3vcd7/olve0BB18jR+zn08bpsRaRjltm3Dx/CdhawIWAUnWs+vm0naNKGzR
	 ZnQTPSLN05p1csUo6u7tBZG5LcEGOVUnkJ9+Zz7zb21k5fvWif/tAdu8KMaaxOSC/Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333858;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-sender-location:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-DNSRBL:X-SPAM-SOURCE-CHECK:
	 X-MAIL;
	bh=9+lRRFcAD/A5Qqiqwno1cFfH5c5yWnz/y+XoRNWVOU4=;
	b=oqeoLRRMB9wTKbcOWkJ3okULWoRWgOlpQnnEvrffiPFIrLSHhy/lmu/fCiYYIYTqIonY
	 2SxiA5MRn6waklvUaPd09Oc6ne16g/hzjePa93EcPazjwmiPLVKWbqCNZ9U83OM8Is7sF
	 /It7vku0swQOHWLD99HpAoNL8qmILXO2l+DRzz8FgCAby8msOdBlFBepWFv+GMxQ0/bBH
	 6rOTnndHHl5olj+IAog8hGuz2RJZTwcrcuiX8mO987WwU4dnEkW02Nh6S3p/K9mPG6HcQ
	 X/9q9Mr+k5z1lsB2NEMPpxVFtAyQSu4WmzqcCtJsDUGRs+DD1o4c5saYo/xso6/qZdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=h3c.com;
	spf=pass smtp.mailfrom=h3c.com;
	arc=none smtp.remote-ip=60.191.123.56
Received: from h3cspam01-ex.h3c.com (smtp.h3c.com [60.191.123.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95656606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 11:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95656606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=h3c.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=h3c.com
Received: from mail.maildlp.com ([172.25.15.155])
	by h3cspam01-ex.h3c.com with ESMTP id 6BFBO5hj087456
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 19:24:05 +0800 (+08)
	(envelope-from yu.chen@h3c.com)
Received: from DAG6EX12-BJD.srv.huawei-3com.com (unknown [10.153.34.14])
	by mail.maildlp.com (Postfix) with ESMTP id B6A8220091FC
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 19:29:04 +0800 (CST)
Received: from DAG6EX10-BJD.srv.huawei-3com.com (10.153.34.12) by
 DAG6EX12-BJD.srv.huawei-3com.com (10.153.34.14) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1258.27; Tue, 15 Dec 2026 19:23:57 +0800
Received: from DAG6EX10-BJD.srv.huawei-3com.com ([fe80::ade6:b219:16f8:9aa8])
 by DAG6EX10-BJD.srv.huawei-3com.com ([fe80::ade6:b219:16f8:9aa8%6]) with mapi
 id 15.02.1258.027; Tue, 15 Dec 2026 19:23:57 +0800
From: Yuchen <yu.chen@h3c.com>
To: "virtualization@lists.linux.dev" <virtualization@lists.linux.dev>
Subject: unsubscribe
Thread-Topic: unsubscribe
Thread-Index: Ad2MhrsBzOI+KhsVS8Gz9z+SI1s38A==
Date: Tue, 15 Dec 2026 11:23:57 +0000
Message-ID: <c448feb9f7d14acba3e44859a891c240@h3c.com>
Accept-Language: zh-CN, en-UM, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-sender-location: DAG2
Content-Type: text/plain; charset="utf-8"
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
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:h3cspam01-ex.h3c.com 6BFBO5hj087456

dW5zdWJzY3JpYmUNCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0NCuacrOmCruS7tuWPiuWFtumZhOS7tuWQ
q+acieaWsOWNjuS4iembhuWboueahOS/neWvhuS/oeaBr++8jOS7hemZkOS6juWPkemAgee7meS4
iumdouWcsOWdgOS4reWIl+WHuueahOS4quS6uuaIlue+pOe7hOOAgg0K56aB5q2i5Lu75L2V5YW2
5LuW5Lq65Lul5Lu75L2V5b2i5byP5L2/55So77yI5YyF5ous5L2G5LiN6ZmQ5LqO5YWo6YOo5oiW
6YOo5YiG5Zyw5rOE6Zyy44CB5aSN5Yi244CB5oiW5pWj5Y+R77yJ5pys6YKu5Lu25Lit55qE5L+h
5oGv44CCDQrlpoLmnpzmgqjplJnmlLbkuobmnKzpgq7ku7bvvIzor7fmgqjnq4vljbPnlLXor53m
iJbpgq7ku7bpgJrnn6Xlj5Hku7bkurrlubbliKDpmaTmnKzpgq7ku7bvvIENClRoaXMgZS1tYWls
IGFuZCBpdHMgYXR0YWNobWVudHMgY29udGFpbiBjb25maWRlbnRpYWwgaW5mb3JtYXRpb24gZnJv
bSBOZXcgSDNDLCB3aGljaCBpcyBpbnRlbmRlZCBvbmx5IGZvciB0aGUgcGVyc29uIG9yIGVudGl0
eSB3aG9zZSBhZGRyZXNzIGlzIGxpc3RlZCBhYm92ZS4NCkFueSB1c2Ugb2YgdGhlIGluZm9ybWF0
aW9uIGNvbnRhaW5lZCBoZXJlaW4gaW4gYW55IHdheSAoaW5jbHVkaW5nLCBidXQgbm90IGxpbWl0
ZWQgdG8sIHRvdGFsIG9yIHBhcnRpYWwgZGlzY2xvc3VyZSwgcmVwcm9kdWN0aW9uLCBvciBkaXNz
ZW1pbmF0aW9uKSBieSBwZXJzb25zIG90aGVyIHRoYW4gdGhlIGludGVuZGVkIHJlY2lwaWVudChz
KSBpcyBwcm9oaWJpdGVkLg0KSWYgeW91IHJlY2VpdmUgdGhpcyBlLW1haWwgaW4gZXJyb3IsIHBs
ZWFzZSBub3RpZnkgdGhlIHNlbmRlciBieSBwaG9uZSBvciBlbWFpbCBpbW1lZGlhdGVseSBhbmQg
ZGVsZXRlIGl0IQ0K
